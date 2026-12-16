"""Reconcile native REAPER extension files without taking over user resources."""

import json
import os
from pathlib import Path
import re
import sqlite3
from contextlib import closing
import sys
import tempfile


def relative(name):
    path = Path(name)
    if path.is_absolute() or ".." in path.parts or not path.parts:
        raise ValueError(f"Invalid extension resource path: {name!r}")
    return path


def collect_links(package, reserved):
    links = {}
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


def registry_owners(database):
    if not database.exists():
        return {}
    with closing(sqlite3.connect(database.as_uri() + "?mode=ro", uri=True)) as db:
        rows = db.execute("""
            SELECT files.path, entries.remote, entries.category, entries.package
            FROM files JOIN entries ON entries.id = files.entry
        """)
        # ReaPack registers its own binary even when loaded from a Nix link.
        # It must stay available to process removals. Normal link ownership
        # checks still protect manually installed binaries.
        return {
            Path(path): "\t".join(identity)
            for path, *identity in rows
            if not (
                identity == ["ReaPack", "Extensions", "ReaPack.ext"]
                and Path(path).match("UserPlugins/reaper_reapack*")
            )
        }


def write_json(path, data):
    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as tmp:
        json.dump(data, tmp, indent=2, sort_keys=True)
    os.replace(tmp.name, path)


def reconcile(root, manifest_path, resume=False):
    pending = root / ".nix-managed/extension-migration"
    reapack = root / "ReaPack"
    managed_list = reapack / ".nix-managed-packages"
    identities = (
        set(managed_list.read_text().splitlines()) if managed_list.is_file() else set()
    )
    database = reapack / "registry.db"
    if resume:
        if not pending.is_file() or (reapack / ".nix-package-request").exists():
            return
        migration = json.loads(pending.read_text())
        if (
            migration.get("manifest") != str(manifest_path)
            or not managed_list.is_file()
            or not database.is_file()
            or identities.intersection(migration["owners"])
        ):
            return

    manifest = json.loads(manifest_path.read_text())
    try:
        owners = registry_owners(database)
    except sqlite3.Error as error:
        print(
            f"warning: Cannot check {database}: {error}. Leaving extension links unchanged.",
            file=sys.stderr,
        )
        return

    # Only the existing ReaPack transaction can uninstall a package. A single
    # overlapping destination defers all files of the native extension.
    requested = manifest["requested"]
    removing = identities.difference(requested) if requested is not None else set()
    reserved = {relative(name) for name in manifest["reserved"]}
    desired = {}
    deferred = set()
    waiting = set()
    for package in manifest["packages"]:
        links = collect_links(package, reserved)
        reserved.update(links)
        conflicts = {owners[path] for path in links if path in owners}
        if not conflicts:
            desired.update(links)
            continue
        deferred.update(links)
        if conflicts <= removing:
            waiting.update(conflicts)
        for identity in sorted(conflicts):
            if identity in removing:
                guidance = (
                    "Launch REAPER to finish removal, then restart or reactivate."
                )
            elif requested is not None and identity in requested:
                guidance = "Remove this entry from packages or packagesByRepository and reactivate."
            elif identity in identities:
                guidance = "Enable ReaPack and specify reapack.packages ([] if empty) to request removal."
            else:
                guidance = "Uninstall this package manually in ReaPack and reactivate."
            label = " / ".join(identity.split("\t"))
            print(
                f"warning: Deferring native {package['name']}. ReaPack owns files via {label}. {guidance}",
                file=sys.stderr,
            )

    state = root / ".nix-managed/extension-links.json"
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
        if path in deferred or path in owners:
            if owned:
                managed[str(path)] = linked
            continue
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

    write_json(state, managed)
    if waiting:
        write_json(pending, {"manifest": str(manifest_path), "owners": sorted(waiting)})
    else:
        pending.unlink(missing_ok=True)
    if migrating:
        old = state.parent / "reascript-links"
        if old.is_dir() and not old.is_symlink():
            for marker in old.rglob("*"):
                if marker.is_symlink():
                    marker.unlink()


if __name__ == "__main__":
    reconcile(Path(sys.argv[1]), Path(sys.argv[2]), "--resume" in sys.argv[3:])
