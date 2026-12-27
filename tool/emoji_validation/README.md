# Isolated EmojiText validation

This harness tests the current draft's `EmojiText` and Unicode classifier
without building the full Karing application. It uses Flutter 3.50.4 and a
locked set of Flutter dependencies. From the repository root:

```sh
python3 tool/emoji_validation/run.py --flutter /path/to/flutter --offline
python3 -m unittest discover -s tool/emoji_validation/tests -v
```

`--offline` is passed to `flutter pub get` and requires locked dependencies to
already exist in `PUB_CACHE`. It does **not** guarantee that Flutter itself
will avoid network access: missing SDK artifacts or bootstrap/update operations
may still require it. For a fully offline run, pre-cache the Flutter SDK and
its artifacts and enforce network isolation separately. Omit `--offline` to
allow pub to download public dependencies. The runner checks the Unicode
source hashes, generated table and pinned test-font hashes, then stages files
in a system temporary directory. It runs `flutter pub get --enforce-lockfile`,
`flutter analyze`, and sequential `flutter test`, then removes the staging
directory. It does not require or copy `vpn-service`.

## Scope and test fixtures

The runner copies the actual repository versions of `text.dart`, `enum.dart`,
`emoji_presentation.dart`, `emoji_unicode_data.dart`, the repository widget
and classifier tests, and the bundled Noto font into the temporary package. Two
**test-only stubs** are used:

- `color.dart` supplies only `opacity80` and `opacity60`, which are referenced
  by a neighboring extension but not by `EmojiText`. The available upstream
  `color.dart` contains unrelated parameter syntax rejected by the tested
  Dart SDK.
- `hotkey_manager` supplies only the enum needed to compile `enum.dart`.
  Real hotkey/plugin functionality is not tested and would otherwise require
  native build dependencies.

The DejaVu Sans test font and its notice are in `fixtures/fonts/`; the Noto
font and its notice are under the repository's `assets/fonts/`. Font families
are explicitly loaded in the pixel tests. The corpus inputs and Unicode
license are in `tool/emoji_unicode/data/`.

Tests exercise selected raster output, VS15, flags, modifiers, keycaps, ZWJ,
Latin/Greek, inherited style and layout properties, UTF-16 round trips,
and the pinned Unicode grapheme/emoji/variation vectors. Pixel-color counts
are heuristics: they do not independently establish glyph identity, visual
quality, clipping, or correctness for every system font. The exact raster
comparison uses only the bundled test font in a headless Linux Flutter engine.

This is **not** a full Karing build or a native-device/IME/accessibility test.
It does not cover plain `Text`, editable `tag` fields, `re_editor`, all
third-party widgets, native Linux fontconfig, or real Windows/macOS/mobile
behavior. Linux-specific widget tests are skipped on other host operating systems.
