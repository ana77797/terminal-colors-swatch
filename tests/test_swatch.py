import subprocess
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class SwatchScriptTest(unittest.TestCase):
    def test_ansi_mode_lists_palette_entries(self):
        result = subprocess.run(
            [str(ROOT / 'bin' / 'swatch.sh'), 'ansi'],
            check=True,
            capture_output=True,
            text=True,
        )
        self.assertIn('bright_white', result.stdout)
        self.assertIn('green', result.stdout)

    def test_unknown_mode_exits_two(self):
        result = subprocess.run(
            [str(ROOT / 'bin' / 'swatch.sh'), 'unknown'],
            capture_output=True,
            text=True,
        )
        self.assertEqual(result.returncode, 2)


if __name__ == '__main__':
    unittest.main()
