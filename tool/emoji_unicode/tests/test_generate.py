import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location('generator', ROOT / 'tool' / 'generate.py')
generator = importlib.util.module_from_spec(spec)
spec.loader.exec_module(generator)


def clone_project(destination):
    destination.mkdir()
    shutil.copytree(ROOT / 'data', destination / 'data')
    shutil.copytree(ROOT / 'tool', destination / 'tool')
    shutil.copy2(ROOT / 'manifest.json', destination / 'manifest.json')


def invoke(root, seed):
    env = os.environ.copy()
    env.update(PYTHONHASHSEED=str(seed), PYTHONDONTWRITEBYTECODE='1')
    return subprocess.run([sys.executable, str(root / 'tool' / 'generate.py')],
                          cwd=root, env=env, capture_output=True, text=True)


class GeneratorTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix='test-', dir=ROOT)
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)

    def test_all_checksum_mismatches_are_rejected(self):
        project = self.root / 'p'
        clone_project(project)
        for name in generator.NAMES:
            file = project / 'data' / name
            original = file.read_bytes()
            file.write_bytes(original + b'\n')
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'SHA-256 mismatch'):
                generator.load_inputs(project / 'data', project / 'manifest.json')
            file.write_bytes(original)

    def test_checksum_failure_does_not_write_output(self):
        project = self.root / 'p'
        clone_project(project)
        (project / 'data' / generator.NAMES[0]).write_bytes(b'corrupted')
        result = invoke(project, 1)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('SHA-256 mismatch', result.stderr)
        self.assertFalse((project / 'generated' / 'emoji_unicode_data.dart').exists())

    def test_deterministic_in_separate_processes_and_expected_digest(self):
        outputs = []
        for i, seed in enumerate((1, 982451653)):
            project = self.root / str(i)
            clone_project(project)
            result = invoke(project, seed)
            self.assertEqual(result.returncode, 0, result.stderr)
            outputs.append((project / 'generated' / 'emoji_unicode_data.dart').read_bytes())
        self.assertEqual(outputs[0], outputs[1])
        manifest = json.loads((ROOT / 'manifest.json').read_text(encoding='utf-8'))
        self.assertEqual(hashlib.sha256(outputs[0]).hexdigest(), manifest['expected_generated_sha256'])

    def test_test_corpus_checksum_is_enforced(self):
        project = self.root / 'p'
        clone_project(project)
        (project / 'data' / 'GraphemeBreakTest-18.txt').write_bytes(b'corrupted')
        with self.assertRaisesRegex(ValueError, 'SHA-256 mismatch'):
            generator.load_inputs(project / 'data', project / 'manifest.json')

    def test_check_compares_without_writing_generated_output(self):
        project = self.root / 'p'
        clone_project(project)
        expected = project / 'expected.dart'
        expected.write_bytes(generator.generate(generator.load_inputs()))
        result = subprocess.run(
            [sys.executable, str(project / 'tool' / 'generate.py'), '--check', str(expected)],
            cwd=project, capture_output=True, text=True,
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertFalse((project / 'generated').exists())
        expected.write_bytes(b'changed')
        result = subprocess.run(
            [sys.executable, str(project / 'tool' / 'generate.py'), '--check', str(expected)],
            cwd=project, capture_output=True, text=True,
        )
        self.assertNotEqual(result.returncode, 0)
        self.assertFalse((project / 'generated').exists())

    def test_emoji_property_and_sequence_policy(self):
        output = generator.generate(generator.load_inputs()).decode('utf-8')
        self.assertIn('const emojiPresentationRanges = <int>[\n', output)
        self.assertIn("  '\\u{23}\\u{FE0F}',\n", output)
        self.assertNotIn("  '\\u{A9}',\n", output)
        self.assertIn("  '\\u{A9}\\u{FE0F}',\n", output)


if __name__ == '__main__':
    unittest.main()
