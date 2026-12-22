"""Run a Windows program with the Wine build selected by Home Manager."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys

from activate import directories, initialize, reconcile


PROGRAM_SUFFIXES = (".exe", ".msi", ".cmd")


def cmd_line(file, args):
    # Wine escapes literal quotes in argv. Expand the complete command once
    # inside cmd.exe so it sees the intended quoting around paths and arguments.
    parts = [".\\" + file.name, *args]
    if any(any(c in part for c in '"\r\n') for part in parts):
        raise ValueError(
            "CMD filenames and arguments cannot contain quotes or newlines"
        )
    return " ".join(
        f'"{part}"'
        if not part or any(c.isspace() or c in "&|<>^()%!" for c in part)
        else part
        for part in parts
    )


def commands(spec):
    tools = [
        "init",
        "status",
        "sync",
        "stop",
        "shell",
        "winecfg",
        "regedit",
        "explorer",
    ]
    if spec["winetricks"]:
        tools.append("winetricks")
    return tools


def desktop_args(spec, args):
    # Return a row number so prefix names never become dialog options.
    names = list(spec["prefixes"])
    if not args:
        args = [
            subprocess.check_output(
                [
                    "zenity",
                    "--file-selection",
                    "--title=Choose a Windows installer",
                    "--file-filter=Windows programs | *.[eE][xX][eE] *.[mM][sS][iI] *.[cC][mM][dD]",
                ],
                text=True,
            ).rstrip("\n")
        ]
    if len(args) != 1 or Path(args[0]).suffix.lower() not in PROGRAM_SUFFIXES:
        raise ValueError("Choose one EXE, MSI or CMD file")
    if not Path(args[0]).is_file():
        raise ValueError("Installer file does not exist")
    rows = [
        item
        for i, name in enumerate(names)
        for item in (str(i), name, spec["prefixes"][name]["path"])
    ]
    choice = subprocess.check_output(
        [
            "zenity",
            "--list",
            "--title=Run in Wine prefix",
            "--text=Select the prefix for this Windows program.",
            "--column=ID",
            "--column=Prefix",
            "--column=Path",
            "--hide-column=1",
            "--print-column=1",
            "--",
            *rows,
        ],
        text=True,
    )
    name = names[int(choice)]
    prefix = spec["prefixes"][name]["path"]
    if not (Path(prefix) / "system.reg").is_file():
        subprocess.run(
            [
                "zenity",
                "--question",
                "--no-markup",
                "--text",
                f"Initialize Wine prefix {prefix} before running this program?",
            ],
            check=True,
        )
        initialize(prefix)
    return [name, str(Path(args[0]).absolute())]


def run(spec, args):
    prefixes = spec["prefixes"]
    if args == ["--complete-prefixes"]:
        print("list", *prefixes, sep="\n")
        return
    if args == ["--complete-commands"]:
        print(*commands(spec), sep="\n")
        return
    if args == ["list"]:
        for name, prefix in prefixes.items():
            print(f"{name}\t{prefix['path']}")
        return

    parser = argparse.ArgumentParser(
        prog="yabridge-run",
        usage="%(prog)s list | PREFIX [--sync | --no-sync] COMMAND [ARGS ...]",
        description="Run an EXE, MSI, CMD or prefix command. Commands: "
        + ", ".join(commands(spec)),
    )
    parser.add_argument("prefix", choices=prefixes)
    parser.add_argument(
        "--sync",
        action=argparse.BooleanOptionalAction,
        default=None,
        help="override post-install sync for this invocation",
    )
    parser.add_argument("command")
    parser.add_argument("args", nargs=argparse.REMAINDER)
    opts = parser.parse_args(args)
    prefix = prefixes[opts.prefix]
    path = Path(prefix["path"])
    cmd = opts.command
    ready = (path / "system.reg").is_file()
    if opts.sync is not None and cmd in ("init", "status", "sync", "stop"):
        parser.error(f"{cmd} does not accept sync flags")
    if cmd in ("init", "status", "sync", "stop") and opts.args:
        parser.error(f"{cmd} takes no arguments")
    if cmd == "status":
        print(
            f"Prefix: {path}\nWine: {os.environ['WINE']}\nInitialized: {'yes' if ready else 'no'}"
        )
        for directory in sorted(directories(prefix)):
            print(f"{'found' if Path(directory).is_dir() else 'missing'}\t{directory}")
        return
    if cmd == "init":
        initialize(str(path))
        return
    if cmd == "sync":
        reconcile(spec, opts.prefix)
        return
    if not ready:
        parser.error(
            f"Prefix {path} is uninitialized. Run yabridge-run {opts.prefix} init first."
        )

    env = dict(os.environ, WINEPREFIX=str(path))
    wine = env["WINE"]
    cwd = None
    extra = opts.args
    auto_sync = False
    if cmd == "stop":
        argv = [env["WINESERVER"], "-k"]
    elif cmd == "shell":
        argv = [env.get("SHELL") or "bash"]
    elif cmd == "winetricks":
        if not spec["winetricks"]:
            parser.error("Enable runner.winetricks.enable to use Winetricks")
        argv = ["winetricks"]
    elif cmd in ("winecfg", "regedit", "explorer"):
        argv = [wine, cmd]
    else:
        auto_sync = spec["autoSync"]
        file = Path(cmd).absolute()
        if not file.is_file() or file.suffix.lower() not in PROGRAM_SUFFIXES:
            parser.error(
                f"Expected an existing EXE, MSI or CMD file or a known command, got {cmd!r}"
            )
        if file.suffix.lower() == ".cmd":
            cwd = file.parent
            env["YABRIDGE_RUN_CMD"] = cmd_line(file, extra)
            argv = [wine, "cmd.exe", "/d", "/v:off", "/c", "%YABRIDGE_RUN_CMD%"]
            extra = []
        elif file.suffix.lower() == ".msi":
            windows_path = subprocess.check_output(
                ["winepath", "-w", str(file)], env=env, text=True
            ).rstrip("\r\n")
            argv = [wine, "msiexec", "/i", windows_path]
        else:
            argv = [wine, str(file)]

    result = subprocess.run([*argv, *extra], env=env, cwd=cwd)
    if result.returncode:
        return result.returncode if result.returncode > 0 else 128 - result.returncode
    if opts.sync or (opts.sync is None and auto_sync):
        reconcile(spec, opts.prefix)


def main():
    spec = json.loads(Path(sys.argv[1]).read_text())
    args = sys.argv[2:]
    os.environ["XDG_CONFIG_HOME"] = spec["configHome"]
    desktop = args[:1] == ["--desktop"] and spec["desktop"]
    try:
        if desktop:
            try:
                args = desktop_args(spec, args[1:])
            except subprocess.CalledProcessError as error:
                if error.returncode == 1:
                    return 0
                raise
        status = run(spec, args)
        if desktop and status:
            raise RuntimeError(f"Windows program exited with status {status}")
        return status
    except (OSError, RuntimeError, ValueError, subprocess.SubprocessError) as error:
        message = f"yabridge-run: {error}"
        print(message, file=sys.stderr)
        if desktop:
            subprocess.run(["zenity", "--error", "--no-markup", "--text", message])
        return 1


if __name__ == "__main__":
    sys.exit(main())
