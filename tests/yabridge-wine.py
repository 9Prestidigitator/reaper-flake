import json
import os
from pathlib import Path
import sys

prefix = Path(os.environ["WINEPREFIX"])
tool = Path(sys.argv[0]).name
(Path.home() / "wine.json").write_text(
    json.dumps({"prefix": str(prefix), "argv": [tool, *sys.argv[1:]]})
)
if tool == "wineboot":
    prefix.mkdir(exist_ok=True)
    (prefix / "system.reg").touch()
if tool == "winepath":
    assert sys.argv[1] == "-w"
    print("Z:" + sys.argv[2])
if "fail" in sys.argv:
    sys.exit(23)
