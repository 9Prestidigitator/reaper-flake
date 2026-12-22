"""Run a normal sync, then remove only recognizable centralized bridge files."""

import fcntl
import filecmp
import json
import os
from pathlib import Path
import subprocess
import sys
import tomllib


def removable(link, roots, retired):
    """Only a Windows symlink under a known source directory can be orphaned."""
    if not link.is_symlink():
        return False
    source = link.readlink()
    if not source.is_absolute() or ".." in source.parts:
        return False
    matching = [root for root in roots if source.is_relative_to(root)]
    if matching:
        if not all(Path(root).is_dir() for root in matching):
            return False
        try:
            source.lstat()
        except FileNotFoundError:
            return True
        return False
    return any(source.is_relative_to(root) for root in retired)


def verified(native, library):
    # Do not follow symlinked directories, including symlinks inside bundles.
    return (
        native.resolve() == native
        and native.is_file()
        and library.is_file()
        and filecmp.cmp(native, library, shallow=False)
    )


def prune_bundle(bundle, library, roots, retired):
    contents = bundle / "Contents"
    native = contents / "x86_64-linux" / bundle.with_suffix(".so").name
    if not verified(native, library):
        return
    links = []
    for arch in ("x86-win", "x86_64-win"):
        directory = contents / arch
        if directory.is_symlink():
            return
        link = directory / bundle.name
        if link.is_symlink() or link.exists():
            if not removable(link, roots, retired):
                return
            links.append(link)
    if not links:
        return
    # Never recursively delete a bundle. Preserve metadata and user resources.
    for link in links:
        link.unlink()
    native.unlink()
    for directory in [
        native.parent,
        *(link.parent for link in links),
        contents,
        bundle,
    ]:
        if not any(directory.iterdir()):
            directory.rmdir()
    print(f"Removed yabridge wrapper: {native}")


def prune(spec):
    config = Path(os.environ["XDG_CONFIG_HOME"]) / "yabridgectl/config.toml"
    with config.open("rb") as stream:
        roots = set(tomllib.load(stream).get("plugin_dirs", []))
    state = Path(spec["state"]).parent
    pending = state / "pending.json"
    unseen = set(json.loads(pending.read_text())) if pending.exists() else set()
    history = state / "sources.json"
    sources = json.loads(history.read_text()) if history.exists() else {}
    if config.parent.parent != Path(spec["configHome"]):
        sources, unseen = {}, set()
    retired = set(sources.get("retired", [])) - roots

    unavailable = {p for p in roots - unseen if not Path(p).is_dir()}
    for path, target in sources.get("aliases", {}).items():
        if not Path(path).is_dir() or str(Path(path).resolve()) != target:
            unavailable.add(path)
    if unavailable:
        print(
            "Skipping yabridge pruning; unavailable plugin directories: "
            + ", ".join(sorted(unavailable)),
            file=sys.stderr,
        )
        return

    for fmt, folder, pattern in (
        ("vst2", ".vst", "*.so"),
        ("clap", ".clap", "*.clap"),
        ("vst3", ".vst3", "*.vst3"),
    ):
        root = Path.home() / folder / "yabridge"
        if not root.is_dir() or root.resolve() != root:
            continue
        if any(root.is_relative_to(p) or Path(p).is_relative_to(root) for p in roots):
            continue
        library = Path(spec["bridgeLib"]) / f"libyabridge-chainloader-{fmt}.so"
        for native in list(root.rglob(pattern)):
            if native.is_symlink():
                continue
            if fmt == "vst3":
                prune_bundle(native, library, roots, retired)
                continue
            link = native.with_suffix(".dll" if fmt == "vst2" else ".clap-win")
            if verified(native, library) and removable(link, roots, retired):
                link.unlink()
                native.unlink()
                print(f"Removed yabridge wrapper: {native}")


def main():
    spec_path, binary, *args = sys.argv[1:]
    flags = []
    requested = False
    for arg in args:
        if arg == "--prune":
            requested = True
        elif arg.startswith("-") and not arg.startswith("--") and "p" in arg:
            requested = True
            remaining = arg.replace("p", "")
            if remaining != "-":
                flags.append(remaining)
        else:
            flags.append(arg)
    if (
        not requested
        or "--help" in flags
        or any(a.startswith("-") and not a.startswith("--") and "h" in a for a in flags)
    ):
        os.execv(binary, [binary, "sync", *flags])

    spec = json.loads(Path(spec_path).read_text())
    state = Path(spec["state"])
    state.parent.mkdir(parents=True, exist_ok=True)
    with state.with_suffix(".prune.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        result = subprocess.run([binary, "sync", *flags])
        if result.returncode:
            return result.returncode
        print("Checking verified centralized yabridge wrappers only.", flush=True)
        prune(spec)


if __name__ == "__main__":
    sys.exit(main())
