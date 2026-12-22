"""Reconcile yabridgectl registrations with the configured Wine prefixes."""

import fcntl
import json
import os
from pathlib import Path
import subprocess
import sys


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


def directories(prefix):
    return {
        str((Path(prefix["path"]) / path).resolve()) for path in prefix["pluginPaths"]
    }


def reconcile(spec, selected=None):
    # Activation owns removals. A runner only adds paths for its selected prefix.
    state = Path(spec["state"])
    state.parent.mkdir(parents=True, exist_ok=True)
    with state.with_suffix(".lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        update_registry(spec, state, selected)


def update_registry(spec, state, selected):
    managed = set(json.loads(state.read_text())) if state.exists() else set()

    def ctl(*args):
        subprocess.run(["yabridgectl", *args], check=True, stdin=subprocess.DEVNULL)

    registered = set(
        subprocess.check_output(["yabridgectl", "list"], text=True).splitlines()
    )
    prefixes = spec["prefixes"]
    if selected is None:
        desired = set().union(*(directories(p) for p in prefixes.values()))
    else:
        desired = directories(prefixes[selected])
    existing = {p for p in desired if Path(p).is_dir()}
    initial = managed.copy()
    managed &= registered

    def save():
        tmp = state.with_suffix(".tmp")
        tmp.write_text(json.dumps(sorted(managed)))
        tmp.replace(state)

    if initial != managed:
        save()
    # Keep ownership history separate from the removal policy. Returning to
    # shared mode must preserve pre-existing manual registrations.
    obsolete = set()
    if selected is None:
        candidates = registered if spec["managePluginPathsExclusively"] else managed
        obsolete = candidates - desired
    for path in sorted(obsolete):
        ctl("rm", path)
        registered.remove(path)
        managed.discard(path)
        save()
    for path in sorted(existing - registered):
        ctl("add", path)
        managed.add(path)
        save()

    if selected is not None:
        ctl("sync", "--no-verify")
        return

    sync = spec["sync"]
    if sync["enable"]:
        flags = ["--no-verify"]
        if sync["force"]:
            flags.append("--force")
        if sync["prune"]:
            missing = [p for p in registered if not Path(p).is_dir()]
            if missing:
                print(
                    "Skipping yabridge pruning because a registered directory is missing",
                    file=sys.stderr,
                )
            else:
                flags.append("--prune")
        ctl("sync", *flags)


if __name__ == "__main__":
    spec = json.loads(Path(sys.argv[1]).read_text())
    for prefix in spec["prefixes"].values():
        if prefix["initialize"]:
            initialize(prefix["path"])
    reconcile(spec)
