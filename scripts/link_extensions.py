"""Reconcile native REAPER extension files without taking over user resources."""

import json
import os
from pathlib import Path
import re
import sys
import tempfile


def relative(name):
    path = Path(name)
    if path.is_absolute() or ".." in path.parts or not path.parts:
        raise ValueError(f"Invalid extension resource path: {name!r}")
    return path


def collect_links(packages, reserved):
    links = {}
    for package in packages:
        root = Path(package["root"])
        for name in package["paths"]:
            source = root / relative(name)
            if name == "Scripts" and not source.exists():
                continue  # Some SWS builds only provide a plugin.
            files = source.rglob("*") if source.is_dir() else [source]
            for file in files:
                if file.is_dir():
                    continue
                if not file.is_file():
                    raise ValueError(f"Missing REAPER extension resource: {file}")
                path = file.relative_to(root)
                if path in reserved or path in links:
                    raise ValueError(f"Multiple REAPER resources provide {path}")
                links[path] = str(file)
    return links


def legacy_links(root, store):
    # ReaImGui and js_ReaScriptAPI previously mirrored each link in state.
    old = root / ".nix-managed/reascript-links"
    if old.is_dir() and not old.is_symlink():
        for marker in old.rglob("*"):
            if marker.is_symlink():
                yield marker.relative_to(old), os.readlink(marker)

    # SWS and ReaPack had no state. Recognize only their original store
    # layouts, including broken links after Nix garbage collection.
    for tree, names in (("UserPlugins", ("sws", "reapack")), ("Scripts", ("sws",))):
        directory = root / tree
        if not directory.is_dir() or directory.is_symlink():
            continue
        for file in directory.iterdir():
            if not file.is_symlink():
                continue
            target = Path(os.readlink(file))
            path = file.relative_to(root)
            package = target.parent.parent
            if (
                package.parent == store
                and target == package / path
                and re.fullmatch(
                    r"[a-z0-9]{32}-reaper-(" + "|".join(names) + r")-extension-[0-9].*",
                    package.name,
                )
            ):
                yield path, str(target)


def reconcile(root, manifest_path, resume=False):
    pending = root / ".nix-managed/extension-migration"
    reapack = root / "ReaPack"
    if resume and (
        not pending.is_symlink()
        or pending.readlink() != manifest_path
        or (reapack / ".nix-package-request").exists()
    ):
        return

    manifest = json.loads(manifest_path.read_text())
    # The startup runner updates this list only after verifying the transaction.
    # Never replace ReaPack files or edit its registry behind its back.
    managed_list = reapack / ".nix-managed-packages"
    identities = (
        set(managed_list.read_text().splitlines()) if managed_list.is_file() else set()
    )
    ready = []
    waiting = []
    for package in manifest["packages"]:
        name = package["reapackName"]
        if name and f"ReaTeam Extensions\tAPI\t{name}" in identities:
            waiting.append(name)
        else:
            ready.append(package)
    if resume and (waiting or not managed_list.is_file()):
        return
    if waiting:
        guidance = (
            "Start REAPER to complete the ReaPack uninstall, then restart it or reactivate Home Manager."
            if manifest["canUninstall"]
            else "Enable ReaPack and remove these entries from its managed package list (use [] for an empty list)."
        )
        print(
            f"warning: Deferring native installation of {', '.join(waiting)}. {guidance}",
            file=sys.stderr,
        )

    state = root / ".nix-managed/extension-links.json"
    reserved = {relative(name) for name in manifest["reserved"]}
    desired = collect_links(ready, reserved)
    migrating = not state.exists()
    if not migrating:
        previous = {relative(k): v for k, v in json.loads(state.read_text()).items()}
    else:
        previous = dict(legacy_links(root, Path(manifest["store"])))

    managed = {}
    for path in sorted(previous.keys() | desired.keys()):
        dest = root / path
        source = desired.get(path)
        # A replaced parent directory must never redirect cleanup elsewhere.
        parents = [root / p for p in reversed(path.parents) if p.parts]
        if any(p.is_symlink() or (p.exists() and not p.is_dir()) for p in parents):
            print(
                f"warning: Skipping REAPER extension under a symlink or non-directory: {dest}",
                file=sys.stderr,
            )
            continue
        linked = os.readlink(dest) if dest.is_symlink() else None
        owned = linked is not None and linked == previous.get(path)
        if source is None:
            if owned:
                dest.unlink()
            continue
        if not owned and (linked is not None or dest.exists()):
            print(
                f"warning: Preserving existing file or link at {dest}. "
                "Uninstall or move the existing copy and reactivate to use the native version.",
                file=sys.stderr,
            )
            continue
        if linked != source:
            dest.parent.mkdir(parents=True, exist_ok=True)
            if owned:
                with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
                    replacement = Path(tmp) / "link"
                    replacement.symlink_to(source)
                    replacement.replace(dest)
            else:
                dest.symlink_to(source)
        managed[str(path)] = source

    with tempfile.NamedTemporaryFile("w", dir=state.parent, delete=False) as tmp:
        json.dump(managed, tmp, indent=2, sort_keys=True)
    os.replace(tmp.name, state)
    if pending.is_symlink():
        pending.unlink()
    if waiting and manifest["canUninstall"]:
        pending.symlink_to(manifest_path)
    if migrating:
        old = state.parent / "reascript-links"
        if old.is_dir() and not old.is_symlink():
            for marker in old.rglob("*"):
                if marker.is_symlink():
                    marker.unlink()


if __name__ == "__main__":
    reconcile(Path(sys.argv[1]), Path(sys.argv[2]), "--resume" in sys.argv[3:])
