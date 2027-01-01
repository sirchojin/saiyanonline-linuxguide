"""Offline tests. No real downloads, Proton execution, or user Steam changes."""
import hashlib
import io
import os
from pathlib import Path
import subprocess
import tarfile
import tempfile
import unittest

SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "install-dwproton.sh"
VERSION = "dwproton-11.0-20"


class InstallerTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix="saiyan-guide-tests-")
        self.addCleanup(self.tmp.cleanup)
        self.base = Path(self.tmp.name)
        self.home = self.base / "home with spaces"
        self.home.mkdir()
        self.native = self.home / ".local/share/Steam"
        self.flatpak = self.home / ".var/app/com.valvesoftware.Steam/.local/share/Steam"
        self.bin = self.base / "bin"
        self.bin.mkdir()
        self.curl_log = self.base / "curl-called"
        curl = self.bin / "curl"
        curl.write_text('''#!/usr/bin/env bash
set -eu
printf '%s\\n' "$@" > "$CURL_LOG"
out=''
while (($#)); do
  if [[ $1 == --output ]]; then out=$2; shift 2; else shift; fi
done
[[ -n $out ]]
cp -- "$FIXTURE" "$out"
''')
        curl.chmod(0o755)
        self.env = os.environ.copy()
        self.env.update(HOME=str(self.home), XDG_DATA_HOME=str(self.home / ".local/share"),
                        LC_ALL="C.UTF-8", LANG="en_US.UTF-8", SCRIPT=str(SCRIPT),
                        CURL_LOG=str(self.curl_log), PATH=f"{self.bin}:{os.environ['PATH']}")

    def run_script(self, *args):
        return subprocess.run(["bash", str(SCRIPT), *args], env=self.env,
                              capture_output=True, text=True, timeout=15)

    def run_function(self, code, **values):
        env = self.env | {k: str(v) for k, v in values.items()}
        return subprocess.run(["bash", "-c", 'set -euo pipefail; source "$SCRIPT"; ' + code],
                              env=env, capture_output=True, text=True, timeout=15)

    def steam(self, path=None):
        path = self.native if path is None else path
        (path / "steamapps").mkdir(parents=True, exist_ok=True)
        return path

    def fixture(self, *, dll=True, extra_manifest=False, unsafe=False, corrupt=False):
        path = self.base / "fixture.tar.xz"
        if corrupt:
            path.write_bytes(b"not a tar archive")
        else:
            members = {
                "bundle/proton": (b"#!/bin/sh\nexit 99\n", 0o755),
                "bundle/compatibilitytool.vdf": (b"manifest", 0o644),
                "bundle/toolmanifest.vdf": (b"manifest", 0o644),
            }
            if dll:
                members["bundle/files/lib/wine/x86_64-windows/wminet_utils.dll"] = (b"fake test DLL", 0o644)
            if extra_manifest:
                members["second/compatibilitytool.vdf"] = (b"manifest", 0o644)
            if unsafe:
                members["../outside"] = (b"must not extract", 0o644)
            with tarfile.open(path, "w:xz") as archive:
                for name, (content, mode) in members.items():
                    info = tarfile.TarInfo(name)
                    info.size, info.mode = len(content), mode
                    archive.addfile(info, io.BytesIO(content))
        return path, hashlib.sha256(path.read_bytes()).hexdigest()

    def install(self, **fixture_options):
        self.steam()
        fixture, digest = self.fixture(**fixture_options)
        # Override constants only inside this isolated test harness, never in the CLI.
        return self.run_function('STEAM_ROOT="$TEST_ROOT"; SHA256="$FIXTURE_SHA"; install_tool',
                                 TEST_ROOT=self.native, FIXTURE=fixture, FIXTURE_SHA=digest)

    def assert_clean(self):
        tools = self.native / "compatibilitytools.d"
        self.assertFalse((tools / f".{VERSION}.install-lock").exists())
        self.assertEqual(list(tools.glob(".saiyanonline-install.*")), [])

    def test_bash_syntax(self):
        result = subprocess.run(["bash", "-n", str(SCRIPT)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_help_english(self):
        result = self.run_script("--help")
        self.assertEqual(result.returncode, 0)
        self.assertIn("optional", result.stdout)

    def test_help_french(self):
        result = self.run_script("--lang", "fr", "--help")
        self.assertEqual(result.returncode, 0)
        self.assertIn("facultatif", result.stdout)

    def test_missing_argument(self):
        self.assertNotEqual(self.run_script("--lang").returncode, 0)

    def test_unknown_argument(self):
        self.assertNotEqual(self.run_script("--unsafe").returncode, 0)

    def test_conflicting_modes(self):
        self.assertNotEqual(self.run_script("--check", "--find-game").returncode, 0)

    def test_missing_steam(self):
        result = self.run_script("--check")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Steam not found", result.stderr)
        self.assertFalse(self.curl_log.exists())

    def test_native_check_read_only(self):
        self.steam()
        before = sorted(str(p) for p in self.home.rglob("*"))
        result = self.run_script("--check")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(str(self.native), result.stdout)
        self.assertEqual(before, sorted(str(p) for p in self.home.rglob("*")))
        self.assertFalse(self.curl_log.exists())

    def test_flatpak_detection(self):
        self.steam(self.flatpak)
        result = self.run_script("--check")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(str(self.flatpak), result.stdout)

    def test_native_symlinks_deduplicated(self):
        self.steam()
        (self.home / ".steam").mkdir()
        (self.home / ".steam/root").symlink_to(self.native, target_is_directory=True)
        (self.home / ".steam/steam").symlink_to(self.native, target_is_directory=True)
        self.assertEqual(self.run_script("--check").returncode, 0)

    def test_ambiguous_installs_refused(self):
        self.steam()
        self.steam(self.flatpak)
        result = self.run_script("--check")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Several", result.stderr)
        self.assertFalse(self.curl_log.exists())

    def test_explicit_native_selection(self):
        self.steam()
        self.steam(self.flatpak)
        result = self.run_script("--check", "--steam", "native")
        self.assertEqual(result.returncode, 0)
        self.assertNotIn(str(self.flatpak), result.stdout)

    def test_custom_path_with_spaces(self):
        custom = self.steam(self.home / "Custom Steam")
        result = self.run_script("--check", "--steam-root", str(custom))
        self.assertEqual(result.returncode, 0)
        self.assertIn(str(custom), result.stdout)

    def test_relative_path_rejected(self):
        self.assertNotEqual(self.run_script("--check", "--steam-root", ".").returncode, 0)

    def test_valid_fixture_install(self):
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue((self.native / "compatibilitytools.d" / VERSION / "proton").is_file())
        args = self.curl_log.read_text()
        self.assertIn("--proto\n=https", args)
        self.assertIn("--proto-redir\n=https", args)
        self.assertIn("github.com/dawn-winery/dwproton-mirror/releases/download/", args)
        self.assert_clean()

    def test_checksum_mismatch(self):
        self.steam()
        fixture, _ = self.fixture()
        result = self.run_function('STEAM_ROOT="$TEST_ROOT"; SHA256="0000"; install_tool',
                                   TEST_ROOT=self.native, FIXTURE=fixture)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("SHA-256", result.stderr)
        self.assertFalse((self.native / "compatibilitytools.d" / VERSION).exists())
        self.assert_clean()

    def test_missing_dll_refused(self):
        result = self.install(dll=False)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("WMI", result.stderr)
        self.assert_clean()

    def test_extra_manifest_refused(self):
        result = self.install(extra_manifest=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("layout", result.stderr)
        self.assert_clean()

    def test_corrupt_archive_refused(self):
        result = self.install(corrupt=True)
        self.assertNotEqual(result.returncode, 0)
        self.assert_clean()

    def test_parent_path_refused(self):
        result = self.install(unsafe=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Unsafe", result.stderr)
        self.assertFalse((self.native / "compatibilitytools.d/outside").exists())
        self.assert_clean()

    def test_existing_incomplete_tool_preserved(self):
        self.steam()
        dest = self.native / "compatibilitytools.d" / VERSION
        dest.mkdir(parents=True)
        sentinel = dest / "keep-me"
        sentinel.write_text("unchanged")
        result = self.install()
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(sentinel.read_text(), "unchanged")
        self.assertFalse(self.curl_log.exists())

    def test_existing_valid_tool_reused(self):
        self.assertEqual(self.install().returncode, 0)
        self.curl_log.unlink()
        result = self.install()
        self.assertEqual(result.returncode, 0)
        self.assertIn("not re-verified", result.stdout)
        self.assertFalse(self.curl_log.exists())

    def test_other_install_lock_preserved(self):
        self.steam()
        lock = self.native / "compatibilitytools.d" / f".{VERSION}.install-lock"
        lock.mkdir(parents=True)
        result = self.install()
        self.assertNotEqual(result.returncode, 0)
        self.assertTrue(lock.exists())
        self.assertFalse(self.curl_log.exists())

    def test_game_finder_uses_real_paths(self):
        self.steam()
        folder = self.native / "steamapps/compatdata/999/pfx/drive_c/users/steamuser/AppData/Local/Saiyan Online"
        folder.mkdir(parents=True)
        exe = folder / "Saiyan Online.exe"
        exe.write_bytes(b"test-only")
        result = self.run_script("--find-game", "--lang", "fr")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(f'Cible : "{exe}"', result.stdout)
        self.assertIn(f'Début dans : "{folder}"', result.stdout)
        self.assertFalse(self.curl_log.exists())

    def test_game_finder_does_not_follow_links(self):
        self.steam()
        outside = self.base / "outside"
        outside.mkdir()
        (outside / "Saiyan Online.exe").write_bytes(b"test")
        game_dir = self.home / "Games"
        game_dir.mkdir()
        (game_dir / "linked").symlink_to(outside, target_is_directory=True)
        self.assertNotEqual(self.run_script("--find-game").returncode, 0)

    @unittest.skipUnless(os.geteuid() == 0, "root-only refusal test")
    def test_install_refuses_root(self):
        result = self.run_script("--yes")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("sudo", result.stderr)
        self.assertFalse(self.curl_log.exists())


if __name__ == "__main__":
    unittest.main()
