import json
import os
from pathlib import Path
import sqlite3
import shlex
import subprocess
import tempfile
import unittest


@unittest.skipUnless(os.environ.get("ACTIVATION_ENTRIES"), "requires Nix activation fixtures")
class ActivationDryRunTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.directory = Path(self.temp.name)
        self.root = self.directory / "resources"
        entries = json.loads(Path(os.environ["ACTIVATION_ENTRIES"]).read_text())
        self.entries = []
        for index, entry in enumerate(entries):
            # Relocate the evaluated scripts into an isolated test directory.
            script_path = shlex.split(entry)[1]
            script = self.directory / f"activation-{index}"
            script.write_text(Path(script_path).read_text().replace(
                "/REAPER_TEST_ROOT", str(self.root)))
            script.chmod(0o755)
            self.entries.append(entry.replace(script_path, str(script)))

    def activate(self, dry_run):
        # Home Manager's run contract: print commands when DRY_RUN is set,
        # otherwise execute them. Exercise the actual evaluated entry points.
        shell = '''
set -euo pipefail
run() {
    if [[ -v DRY_RUN ]]; then
        printf 'would run: %s\\n' "$*"
    else
        "$@"
    fi
}
'''
        environment = os.environ.copy()
        environment.pop("DRY_RUN", None)
        if dry_run:
            environment["DRY_RUN"] = "1"
        return subprocess.run(
            [os.environ["TEST_SHELL"], "-c", shell + "\n".join(self.entries)],
            env=environment, check=True, capture_output=True, text=True)

    def snapshot(self):
        return {
            str(path.relative_to(self.root)): (
                "link", os.readlink(path)
            ) if path.is_symlink() else (
                "directory",
            ) if path.is_dir() else (
                "file", path.read_bytes(), path.stat().st_mode, path.stat().st_mtime_ns
            )
            for path in self.root.rglob("*")
        }

    def test_dry_run_does_not_create_resource_directory(self):
        result = self.activate(dry_run=True)
        self.assertFalse(self.root.exists())
        self.assertEqual(result.stdout.count("would run:"), 3)

    def test_unset_envelope_colors_preserve_manual_rules(self):
        state = self.root / ".nix-managed/reaper-env-colors.ini"
        state.parent.mkdir(parents=True)
        state.write_text('COLOR 1 "Volume OR Pan" 20a0ff\n')
        target = self.root / "reaper-env-colors.ini"
        manual = b"COLOR 0 Wet ffaa00\r\n"
        target.write_bytes(manual + b'COLOR 1 "Volume OR Pan" 20a0ff\r\n')
        self.activate(dry_run=False)
        self.assertEqual(target.read_bytes(), manual)
        self.assertFalse(state.exists())

    def test_unset_bindings_remove_rewritten_copies_only(self):
        state = self.root / ".nix-managed/reaper-kb.ini"
        state.parent.mkdir(parents=True)
        state.write_text("KEY 1 74 _my_action 0\t# original\nKEY 1 74 1 102\n")
        target = self.root / "reaper-kb.ini"
        unrelated = b"KEY 1 74 40285 0\r\nKEY 1 74 _my_action 32060\nKEY 5 74 _my_action 0\n"
        target.write_bytes(
            b"KEY  1\t74 _my_action 0  # rewritten\r\n"
            b"KEY 1 74 _my_action 0\r\nKEY 1 74 1 102\r\n" + unrelated
        )
        self.activate(dry_run=False)
        self.assertEqual(target.read_bytes(), unrelated)
        self.assertFalse(state.exists())

    def test_native_extension_waits_for_reapack_removal(self):
        managed = self.root / "ReaPack/.nix-managed-packages"
        managed.parent.mkdir(parents=True)
        db = sqlite3.connect(managed.with_name("registry.db"))
        self.addCleanup(db.close)
        db.executescript("""
            CREATE TABLE entries(id, remote, category, package);
            CREATE TABLE files(entry, path);
            INSERT INTO entries VALUES (2, 'ReaPack', 'Extensions', 'ReaPack.ext');
            INSERT INTO files VALUES (2, 'UserPlugins/reaper_reapack.so');
            INSERT INTO entries VALUES (1, 'Third Party', 'Tools', 'custom.ext');
            INSERT INTO files VALUES (1, 'UserPlugins/sws.so');
        """)
        plugin = self.root / "UserPlugins/sws.so"
        plugin.parent.mkdir()
        plugin.write_text("ReaPack copy")
        script = self.root / "Scripts/sws.lua"
        pending = self.root / ".nix-managed/extension-migration"

        result = self.activate(dry_run=False)
        self.assertIn("Uninstall this package manually", result.stderr)
        self.assertTrue((self.root / "UserPlugins/reaper_reapack.so").is_symlink())
        self.assertFalse(pending.exists())
        self.assertFalse(script.exists())

        managed.write_text("Third Party\tTools\tcustom.ext\n")
        self.activate(dry_run=False)
        self.assertTrue(pending.is_file())
        self.assertEqual(plugin.read_text(), "ReaPack copy")
        self.assertFalse(script.exists())
        request = managed.with_name(".nix-package-request")
        self.assertEqual(request.read_text(), "")

        # Simulate the verified ReaPack transaction before reactivation.
        db.executescript("DELETE FROM files WHERE entry=1; DELETE FROM entries WHERE id=1;")
        plugin.unlink()
        managed.write_text("")
        request.unlink()
        self.activate(dry_run=False)
        self.assertTrue(plugin.is_symlink())
        self.assertTrue(script.is_symlink())
        self.assertFalse(pending.exists())

    def test_extension_upgrade_cleanup_and_local_override(self):
        self.activate(dry_run=False)
        state = self.root / ".nix-managed/extension-links.json"
        plugin = self.root / "UserPlugins/reaper_reapack.so"
        installed = os.readlink(plugin)
        obsolete = plugin.with_name("obsolete.so")
        old = "/nix/store/previous-version/UserPlugins"
        plugin.unlink()
        plugin.symlink_to(old + "/reaper_reapack.so")
        obsolete.symlink_to(old + "/obsolete.so")
        state.write_text(json.dumps({
            "UserPlugins/reaper_reapack.so": os.readlink(plugin),
            "UserPlugins/obsolete.so": os.readlink(obsolete),
        }))

        self.activate(dry_run=False)
        self.assertEqual(os.readlink(plugin), installed)
        self.assertFalse(obsolete.is_symlink())

        plugin.unlink()
        plugin.write_text("manual install")
        result = self.activate(dry_run=False)
        self.assertIn("warning: Preserving", result.stderr)
        self.assertEqual(plugin.read_text(), "manual install")
        self.assertNotIn("UserPlugins/reaper_reapack.so", json.loads(state.read_text()))

    def test_dry_run_preserves_existing_configuration_and_state(self):
        self.activate(dry_run=False)
        self.assertIn("test=managed", (self.root / "reaper.ini").read_text())
        self.assertTrue((self.root / "seed.txt").exists())
        self.assertTrue((self.root / "Data/theme.txt").is_symlink())
        self.assertTrue((self.root / "linked.txt").is_symlink())
        self.assertTrue((self.root / "generated.txt").exists())
        self.assertTrue((self.root / "Scripts/test.lua").exists())
        self.assertTrue((self.root / "ReaPack/.nix-sync-requested").exists())
        (self.root / "reaper.ini").write_text("[reaper]\ntest=user-change\n")
        stale = self.root / ".nix-managed/stale.ini"
        stale.write_text(json.dumps({"version": 2, "sections": {"old": {"key": "value"}}}))
        (self.root / "stale.ini").write_text("[old]\nkey=value\n")
        before = self.snapshot()
        self.activate(dry_run=True)
        self.assertEqual(self.snapshot(), before)
        self.activate(dry_run=False)
        self.assertIn("test=managed", (self.root / "reaper.ini").read_text())
        self.assertFalse(stale.exists())
        self.assertNotIn("key=value", (self.root / "stale.ini").read_text())


if __name__ == "__main__":
    unittest.main()
