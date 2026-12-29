import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

// SHA-256 pins the original supplied texts; these do not establish provenance
// for binaries distributed separately from this source checkout.
const documentHashes = <String, String>{
  'LICENSE.md':
      '3ac98449691ad33f12af808c6318984ea2de019c4309717b56a6ae9d9dfeda41',
  'assets/zashboard/THIRD_PARTY_NOTICES.md':
      'd6d25b800446d6e69d202c8dc5cb91496a56d133cbf98fda774119f81101c328',
  'assets/licenses/GPL-3.0.txt':
      '3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986',
  'assets/licenses/CC-BY-4.0.txt':
      '9e5f1b3c610b9c2da5c313bf81d577a7d1acec686bdb0384edefa6df0f90cd94',
  'assets/licenses/Noto-Emoji-OFL-1.1.txt':
      '6a73f9541c2de74158c0e7cf6b0a58ef774f5a780bf191f2d7ec9cc53efe2bf2',
  'assets/licenses/core-js-3.6.5-MIT.txt':
      '4003e24135fde907d7069bb73aad64092cfe662b26914296f2f7f1e16e1f15a6',
  'assets/licenses/three.js-r185-MIT.txt':
      '8b378ebe60e2fe500158cb0ac71cb5e8b7d92953c2abcc63a0eb90499653b5bc',
};

const sourceHashes = <String, String>{
  'assets/fonts/Emoji.ttf':
      '5518909b476eded6a4567288bf4709ee5a2a8e346b79f7082ae183ae19d2b879',
  'assets/zashboard/assets/NotoColorEmoji-flagsonly-CWWDk9km.ttf':
      'bccb829e97ca446771231993cf5bff3449974851201c497be6d6d52e906aae7b',
  'assets/zashboard/assets/earth-renderer-Dh_x8rMR.js':
      '5be1f7dc1e5fbb103e0ee204dc140d1bfb817b39f7692bb3861cd24c3173b61e',
  'assets/zashboard/assets/index-Bis4tMDI.js':
      'eab2a541e9c5c98e772560cc6c49bef0dd22eaf69952129a3d8b4ccb3438f325',
};

void main() {
  test('bundled legal texts retain the supplied bytes', () {
    for (final entry in documentHashes.entries) {
      expect(
        sha256.convert(File(entry.key).readAsBytesSync()).toString(),
        entry.value,
        reason: entry.key,
      );
    }
  });

  test('official source markers support the explicitly limited references', () {
    final license = File('LICENSE.md').readAsStringSync();
    final notice = File('assets/zashboard/THIRD_PARTY_NOTICES.md')
        .readAsStringSync();
    final renderer = File('assets/zashboard/assets/earth-renderer-Dh_x8rMR.js')
        .readAsStringSync();
    final index = File('assets/zashboard/assets/index-Bis4tMDI.js')
        .readAsStringSync();
    expect(license, contains('GNU General Public License'));
    expect(license, contains('no derivative work may use the name'));
    expect(notice, contains('Solar System Scope'));
    expect(notice, contains('not bundled'));
    expect(renderer, contains('Three.js r185'));
    expect(index, contains('3.6.5'));
    for (final entry in sourceHashes.entries) {
      expect(
        sha256.convert(File(entry.key).readAsBytesSync()).toString(),
        entry.value,
        reason: entry.key,
      );
    }
    final sources = File('assets/licenses/SOURCES.txt').readAsStringSync();
    expect(sources, contains('not a complete software bill of materials'));
    for (final fact in <String>[
      'GPL version 3',
      'any later version',
      'additional condition about',
      'Copyright 2022 Google Inc.',
      'not byte-identical',
      'transformations are unknown',
      'assets/fonts/Emoji.ttf',
      'assets/zashboard/assets/NotoColorEmoji-flagsonly-CWWDk9km.ttf',
      'assets/zashboard/assets/earth-renderer-Dh_x8rMR.js',
      'assets/zashboard/assets/index-Bis4tMDI.js',
      'assets/zashboard/assets/earth-day-O5DYyPrv.webp',
      'assets/zashboard/assets/earth-night-DiMNTAKM.webp',
      'assets/zashboard/assets/earth-surface-DQPefyI6.webp',
      'assets/zashboard/assets/background-DTLDDGUj.jpg',
      'assets/zashboard/THIRD_PARTY_NOTICES.md',
      'Solar System Scope',
      'not bundled',
      'not a complete',
    ]) {
      expect(sources, contains(fact), reason: fact);
    }
  });

  test('bundle paths are declared', () {
    final spec = File('pubspec.yaml').readAsStringSync();
    expect(spec, contains('    - LICENSE.md'));
    expect(spec, contains('    - assets/licenses/'));
    expect(spec, contains('    - assets/zashboard/'));
  });
}
