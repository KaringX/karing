#!/usr/bin/env python3
"""Run EmojiText tests in a disposable, source-extracted Flutter harness.

Only the explicitly listed public widget files and fonts are copied. This is
not a Karing application build; see README.md for the two test-only stubs.
"""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
FIXTURES = HERE / 'fixtures'
WIDGETS = ROOT / 'lib' / 'screens' / 'widgets'
WIDGET_FILES = ('text.dart', 'enum.dart', 'emoji_presentation.dart',
                'emoji_unicode_data.dart')
FONT_HASHES = {
    ROOT / 'assets' / 'fonts' / 'NotoColorEmoji.ttf':
        '15671215ab769fdc7162a045d56fd7d7e477c51b04e6b3c761d914d8fdd6cc44',
    FIXTURES / 'fonts' / 'DejaVuSans.ttf':
        '4383d51405d8ed99ff404fe546182aee4438781d16d6580e4a2e4eac95ba0db6',
}


def check_font(path, expected):
    with path.open('rb') as source:
        digest = hashlib.sha256()
        for block in iter(lambda: source.read(1024 * 1024), b''):
            digest.update(block)
    if digest.hexdigest() != expected:
        raise ValueError('test font SHA-256 mismatch: ' + str(path))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--flutter', default='flutter',
                        help='Flutter executable (tested with Flutter 3.50.4)')
    parser.add_argument('--offline', action='store_true',
                        help='pass --offline to pub; Flutter may still need network for SDK artifacts')
    args = parser.parse_args()
    for path, expected in FONT_HASHES.items():
        check_font(path, expected)
    flutter = shutil.which(args.flutter)
    if flutter is None:
        parser.error('Flutter executable not found: ' + args.flutter)
    env = os.environ.copy()
    env.setdefault('FLUTTER_SUPPRESS_ANALYTICS', 'true')
    env.setdefault('PYTHONDONTWRITEBYTECODE', '1')
    generator = ROOT / 'tool' / 'emoji_unicode' / 'tool' / 'generate.py'
    table = WIDGETS / 'emoji_unicode_data.dart'
    subprocess.run([sys.executable, str(generator), '--check', str(table)],
                   cwd=ROOT, env=env, check=True)
    with tempfile.TemporaryDirectory(prefix='karing-emoji-test-') as directory:
        stage = Path(directory)
        widgets = stage / 'lib' / 'screens' / 'widgets'
        widgets.mkdir(parents=True)
        for filename in WIDGET_FILES:
            shutil.copyfile(WIDGETS / filename, widgets / filename)
        shutil.copyfile(FIXTURES / 'color.dart', widgets / 'color.dart')
        shutil.copytree(FIXTURES / 'hotkey_manager', stage / 'stubs' / 'hotkey_manager')
        shutil.copytree(FIXTURES / 'fonts', stage / 'fonts')
        shutil.copytree(ROOT / 'tool' / 'emoji_unicode' / 'data', stage / 'data')
        assets = stage / 'assets' / 'fonts'
        assets.mkdir(parents=True)
        shutil.copyfile(ROOT / 'assets' / 'fonts' / 'NotoColorEmoji.ttf',
                        assets / 'NotoColorEmoji.ttf')
        for filename in ('pubspec.yaml', 'pubspec.lock'):
            shutil.copyfile(FIXTURES / filename, stage / filename)
        shutil.copytree(HERE / 'test', stage / 'test')
        for filename in ('emoji_text_draft_test.dart', 'emoji_presentation_test.dart'):
            shutil.copyfile(ROOT / 'test' / filename, stage / 'test' / filename)
        get = [flutter, 'pub', 'get', '--enforce-lockfile']
        if args.offline:
            get.append('--offline')
        for command in (get,
                        [flutter, 'analyze', '--no-pub'],
                        [flutter, 'test', '--no-pub', '--concurrency=1',
                         '--reporter', 'expanded']):
            print('+', ' '.join(command), flush=True)
            subprocess.run(command, cwd=stage, env=env, check=True)
    print('Source-extracted emoji harness completed successfully.', flush=True)


if __name__ == '__main__':
    main()
