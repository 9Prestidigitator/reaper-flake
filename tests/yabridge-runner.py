"""Check the installed CLI against a recording Wine substitute in a build sandbox."""

import json
import os
from pathlib import Path
import subprocess
import sys

home = Path(os.environ["HOME"])
runner = sys.argv[1]
log = home / "wine.json"
prefix = home / "Prefix One"
installer = home / "Setup & extras.EXE"
msi = home / "Setup (x64).MSI"
os.environ["WINEPREFIX"] = str(home / "wrong")
os.environ["SHELL"] = "bash"


def call(*args, code=0):
    result = subprocess.run([runner, *args], capture_output=True, text=True)
    assert result.returncode == code, (args, result)
    return result.stdout


def last():
    result = json.loads(log.read_text())
    assert result["prefix"] == str(prefix)
    return result["argv"]


assert call("list").splitlines() == [f"first\t{prefix}", f"second\t{home}/other"]
assert "Initialized: no" in call("first", "status")
call("unknown", "init", code=2)
call("first", "winecfg", code=2)
assert not prefix.exists()
prefix.mkdir()
(prefix / "unrelated").touch()
call("first", "init", code=1)
assert not log.exists()
(prefix / "unrelated").unlink()
call("first", "init")
assert last() == ["wineserver", "-w"]
assert "Initialized: yes" in call("first", "status")
assert call("first", "shell", "-c", 'echo "$WINEPREFIX"').strip() == str(prefix)
for tool in ["winecfg", "regedit", "explorer"]:
    call("first", tool)
    assert last() == ["wine", tool]
call("first", "winetricks", code=2)
call("first", "stop")
assert last() == ["wineserver", "-k"]
call("first", "init")
assert last() == ["wineserver", "-k"]
installer.touch()
msi.touch()
folder = prefix / "New Plugins"
folder.mkdir()
state = home / ".local/state/yabridge/managed.json"
call("first", "--sync", installer, "fail", code=23)
assert not state.exists()
call("first", "--no-sync", installer, "/S", "a b", "--sync")
assert last() == ["wine", str(installer), "/S", "a b", "--sync"]
assert not state.exists()
script = folder / "Setup & extras.CmD"
script.touch()
call("first", "--no-sync", script, "/quiet", "a b", "a&b", "")
assert last() == ["wine", "cmd.exe", "/d", "/v:off", "/c", "%YABRIDGE_RUN_CMD%"]
record = json.loads(log.read_text())
assert record["cwd"] == str(folder)
assert record["cmd"] == r'".\Setup & extras.CmD" /quiet "a b" "a&b" ""'
call("first", script, 'bad"arg', code=1)
assert not state.exists()
call("first", msi, "/quiet")
assert last() == ["wine", "msiexec", "/i", "Z:" + str(msi), "/quiet"]
assert json.loads(state.read_text()) == [str(folder)]
assert not (home / "wrong").exists()
