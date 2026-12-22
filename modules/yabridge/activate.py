"""Reconcile yabridgectl registrations with the configured Wine prefixes."""

import fcntl
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

import tomlkit


def initialize(prefix):
    if not (Path(prefix) / "system.reg").exists():
        if Path(prefix).exists() and any(Path(prefix).iterdir()):
            raise RuntimeError(f"Refusing to initialize nonempty directory {prefix}")
        Path(prefix).parent.mkdir(parents=True, exist_ok=True)
        # Avoid interactive Wine Mono and Gecko installers during activation.
        overrides = os.environ.get("WINEDLLOVERRIDES", "")
        env = dict(
            os.environ,
            WINEPREFIX=prefix,
            WINEDLLOVERRIDES=f"{overrides};mscoree,mshtml=".lstrip(";"),
        )
        subprocess.run(["wineboot", "-i"], env=env, check=True, timeout=180)
        subprocess.run(["wineserver", "-w"], env=env, check=True, timeout=180)


def provision(prefix, verbs):
    if not verbs:
        return
    path = Path(prefix)
    if not (path / "system.reg").is_file():
        raise SystemExit(
            f"Cannot install Winetricks verbs in uninitialized prefix {prefix}. "
            "Initialize it first or set initialize = true."
        )
    env = dict(os.environ, WINEPREFIX=prefix, WINE="wine", WINESERVER="wineserver")
    # Winetricks list-installed reads this same log. Recheck after each verb
    # because it may also install a later dependency.
    log = path / "winetricks.log"
    for verb in dict.fromkeys(verbs):
        if log.is_file() and verb in log.read_text().splitlines():
            continue
        print(f"Installing Winetricks verb {verb} in {prefix}", flush=True)
        result = subprocess.run(
            ["winetricks", "-q", verb], env=env, stdin=subprocess.DEVNULL
        )
        if result.returncode:
            raise SystemExit(
                f"Winetricks failed to install {verb} in {prefix} (exit {result.returncode})."
            )


def declared_paths(prefix):
    return [Path(prefix["path"]) / path for path in prefix["pluginPaths"]]


def directories(prefix):
    return {str(path.resolve()) for path in declared_paths(prefix)}


def reconcile(spec, selected=None):
    # Activation owns removals. A runner only adds paths for its selected prefix.
    state = Path(spec["state"])
    state.parent.mkdir(parents=True, exist_ok=True)
    with state.with_suffix(".lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        if selected is None:
            for prefix in spec["prefixes"].values():
                if prefix["initialize"]:
                    initialize(prefix["path"])
                provision(prefix["path"], prefix["winetricks"])
        update_registry(spec, state, selected)


def replace_text(path, text):
    if path.exists() and path.read_text() == text:
        return
    tmp = tempfile.NamedTemporaryFile(dir=path.parent, delete=False, mode="w")
    try:
        with tmp:
            tmp.write(text)
        os.replace(tmp.name, path)
    finally:
        Path(tmp.name).unlink(missing_ok=True)


def wrapper_sources():
    # A manual sync may have installed plugins between two activations.
    for fmt in (".vst", ".vst3", ".clap"):
        root = Path.home() / fmt / "yabridge"
        for link in root.rglob("*"):
            if link.is_symlink():
                yield link.resolve()


def update_registry(spec, state, selected):
    managed = set(json.loads(state.read_text())) if state.exists() else set()
    pending_file = state.with_name("pending.json")
    pending = (
        set(json.loads(pending_file.read_text())) if pending_file.exists() else set()
    )

    def ctl(*args):
        subprocess.run(["yabridgectl", *args], check=True, stdin=subprocess.DEVNULL)

    # Let the installed CLI validate the configuration and supply its defaults.
    subprocess.run(["yabridgectl", "list"], check=True, stdout=subprocess.DEVNULL)
    config = (Path(spec["configHome"]) / "yabridgectl/config.toml").resolve()
    doc = tomlkit.parse(config.read_text())
    original = doc.get("plugin_dirs", [])
    registered = set(original)
    prefixes = spec["prefixes"]
    if selected is None:
        desired = set().union(*(directories(p) for p in prefixes.values()))
        retained = (
            set() if spec["managePluginPathsExclusively"] else registered - managed
        )
    else:
        desired = directories(prefixes[selected])
        retained = registered

    # Only claim paths added by the module, even in exclusive mode.
    added = desired - registered
    target = retained | desired
    managed = (managed & registered & target) | added
    missing = {p for p in target if not Path(p).is_dir()}
    # Existing registrations without history are conservatively treated as seen.
    pending = (pending | added) & missing
    if (
        pending
        and selected is None
        and spec["sync"]["enable"]
        and spec["sync"]["prune"]
    ):
        for source in wrapper_sources():
            pending = {p for p in pending if not source.is_relative_to(p)}
            if not pending:
                break

    # Track the declared spelling as well as its target. Losing a symlink
    # must not look like deliberately unregistering its former destination.
    history = state.with_name("sources.json")
    sources = json.loads(history.read_text()) if history.exists() else {}
    if selected is None:
        previous = sources.get("aliases", {})
        aliases = {}
        for prefix in prefixes.values():
            for path in declared_paths(prefix):
                key = str(path)
                resolved = str(path.resolve())
                if not path.is_dir() and key in previous:
                    aliases[key] = previous[key]
                elif resolved != key and path.is_dir():
                    aliases[key] = resolved
        retired = (set(sources.get("retired", [])) | registered) - target
        if retired:
            # Forget old registrations once no wrapper references them.
            retired = {
                root
                for source in wrapper_sources()
                for root in retired
                if source.is_relative_to(root)
            }
        replace_text(
            history, json.dumps({"aliases": aliases, "retired": sorted(retired)})
        )

    if len(original) != len(target) or registered != target:
        doc["plugin_dirs"] = tomlkit.item(sorted(target)).multiline(True)
        replace_text(config, tomlkit.dumps(doc))
    replace_text(state, json.dumps(sorted(managed)))
    replace_text(pending_file, json.dumps(sorted(pending)))

    if selected is not None:
        ctl("sync", "--no-verify")
        return

    sync = spec["sync"]
    if sync["enable"]:
        flags = ["--no-verify"]
        if sync["force"]:
            flags.append("--force")
        if sync["prune"]:
            unavailable = missing - pending
            if unavailable:
                print(
                    "Skipping yabridge pruning because previously registered directories are unavailable: "
                    + ", ".join(sorted(unavailable)),
                    file=sys.stderr,
                )
            else:
                flags.append("--prune")
        ctl("sync", *flags)


if __name__ == "__main__":
    spec = json.loads(Path(sys.argv[1]).read_text())
    reconcile(spec)
