import re
import tomllib
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HEX_RE = re.compile(r'^#[0-9a-f]{6}$')
REQUIRED_ANSI = {
    'black',
    'red',
    'green',
    'yellow',
    'blue',
    'magenta',
    'cyan',
    'white',
    'bright_black',
    'bright_red',
    'bright_green',
    'bright_yellow',
    'bright_blue',
    'bright_magenta',
    'bright_cyan',
    'bright_white',
}


def iter_strings(value):
    if isinstance(value, dict):
        for child in value.values():
            yield from iter_strings(child)
    elif isinstance(value, list):
        for child in value:
            yield from iter_strings(child)
    elif isinstance(value, str):
        yield value


class PaletteConfigTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.config = tomllib.loads((ROOT / 'colors.toml').read_text(encoding='utf-8'))
        cls.bash_text = (ROOT / 'bash' / 'colors.sh').read_text(encoding='utf-8')

    def test_sections(self):
        self.assertEqual(set(self.config), {'meta', 'ui', 'ansi', 'accents'})

    def test_ansi_names(self):
        self.assertEqual(set(self.config['ansi']), REQUIRED_ANSI)

    def test_hex_values_are_valid(self):
        for value in iter_strings(self.config):
            if value.startswith('#'):
                self.assertRegex(value, HEX_RE)

    def test_bash_palette_is_in_sync(self):
        for value in iter_strings(self.config):
            if value.startswith('#'):
                self.assertIn(value, self.bash_text)


if __name__ == '__main__':
    unittest.main()
