"""Reconcile only directories registered by this module, using yabridgectl."""

import json
import os
from pathlib import Path
import subprocess
import sys


def activate(spec):
    state = Path(spec["state"])
    managed = set(json.loads(state.read_text())) if state.exists() else set()
    for prefix in spec["initialize"]:
        if not (Path(prefix) / "system.reg").exists():
            if Path(prefix).exists() and any(Path(prefix).iterdir()):
                raise RuntimeError(
                    f"Refusing to initialize nonempty directory {prefix}"
                )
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

    def ctl(*args):
        subprocess.run(["yabridgectl", *args], check=True, stdin=subprocess.DEVNULL)

    registered = set(
        subprocess.check_output(["yabridgectl", "list"], text=True).splitlines()
    )
    desired = {str(Path(p).resolve()) for p in spec["paths"]}
    existing = {p for p in desired if Path(p).is_dir()}
    initial = managed.copy()
    managed &= registered

    def save():
        state.parent.mkdir(parents=True, exist_ok=True)
        tmp = state.with_suffix(".tmp")
        tmp.write_text(json.dumps(sorted(managed)))
        tmp.replace(state)

    if initial != managed:
        save()
    for path in sorted(managed - desired):
        ctl("rm", path)
        registered.remove(path)
        managed.remove(path)
        save()
    for path in sorted(existing - registered):
        ctl("add", path)
        managed.add(path)
        save()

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
    activate(json.loads(Path(sys.argv[1]).read_text()))
