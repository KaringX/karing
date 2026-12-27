import hashlib
import importlib.util
from pathlib import Path
import tempfile
import unittest

MODULE = Path(__file__).resolve().parents[1] / 'run.py'
spec = importlib.util.spec_from_file_location('emoji_validation_runner', MODULE)
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)


class FontCheckTests(unittest.TestCase):
    def test_modified_font_is_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'font.ttf'
            path.write_bytes(b'controlled test bytes')
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            runner.check_font(path, digest)
            path.write_bytes(b'modified test bytes')
            with self.assertRaisesRegex(ValueError, 'SHA-256 mismatch'):
                runner.check_font(path, digest)

    def test_widget_copy_list_does_not_include_private_sources(self):
        self.assertEqual(set(runner.WIDGET_FILES), {
            'text.dart', 'enum.dart', 'emoji_presentation.dart',
            'emoji_unicode_data.dart',
        })


if __name__ == '__main__':
    unittest.main()
