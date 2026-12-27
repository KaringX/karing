import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/widgets/text.dart';
import 'package:material_ui/material_ui.dart';

const _plainStyle = TextStyle(
  inherit: false,
  fontFamily: 'DejaVuTest',
  fontSize: 38,
  color: Colors.black,
  fontWeight: FontWeight.w500,
  letterSpacing: 0.3,
);

Future<Uint8List> _pixels(GlobalKey key) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 1);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    return Uint8List.fromList(data!.buffer.asUint8List());
  } finally {
    image.dispose();
  }
}

int _colorPixels(Uint8List pixels) {
  var count = 0;
  for (var i = 0; i < pixels.length; i += 4) {
    final r = pixels[i], g = pixels[i + 1], b = pixels[i + 2];
    if (pixels[i + 3] > 0 &&
        ((r - g).abs() > 15 || (r - b).abs() > 15 || (g - b).abs() > 15)) {
      count++;
    }
  }
  return count;
}

Widget _frame(GlobalKey key, Widget child) => MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: RepaintBoundary(
        key: key,
        child: SizedBox(
          width: 340,
          height: 130,
          child: ColoredBox(color: Colors.white, child: child),
        ),
      ),
    ),
  ),
);

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final entry in {
      'DejaVuTest': 'fonts/DejaVuSans.ttf',
      'KaringColorEmoji': 'assets/fonts/NotoColorEmoji.ttf',
    }.entries) {
      final loader = FontLoader(entry.key)
        ..addFont(rootBundle.load(entry.value));
      await loader.load();
    }
  });

  testWidgets('sampled emoji paint color while VS15 and normal text do not', (
    tester,
  ) async {
    for (final sample in <String>[
      '😀',
      '😀️',
      '🇺🇸',
      '👩‍💻',
      '👍🏽',
      '1️⃣',
      '❤️',
    ]) {
      final key = GlobalKey();
      await tester.pumpWidget(
        _frame(key, EmojiText(sample, style: _plainStyle)),
      );
      await tester.pump();
      final pixels = (await tester.runAsync(() => _pixels(key)))!;
      expect(_colorPixels(pixels), greaterThan(20), reason: sample);
      final rich = tester.widget<RichText>(
        find.descendant(
          of: find.byType(EmojiText),
          matching: find.byType(RichText),
        ),
      );
      expect(rich.text.toPlainText(), sample);
    }
    for (final sample in <String>['❤︎', 'A', 'Ω']) {
      final key = GlobalKey();
      await tester.pumpWidget(
        _frame(key, EmojiText(sample, style: _plainStyle)),
      );
      await tester.pump();
      final pixels = (await tester.runAsync(() => _pixels(key)))!;
      expect(_colorPixels(pixels), 0, reason: sample);
    }
  }, skip: !Platform.isLinux);

  testWidgets(
    'mixed text preserves style, content, scaling and layout options',
    (tester) async {
      const input = 'Ωbc 😀 and 🇺🇸 end';
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
              child: const SizedBox(
                width: 90,
                child: EmojiText(
                  input,
                  style: _plainStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
              ),
            ),
          ),
        ),
      );
      final finder = find.descendant(
        of: find.byType(EmojiText),
        matching: find.byType(RichText),
      );
      final rich = tester.widget<RichText>(finder);
      final root = rich.text as TextSpan;
      expect(root.toPlainText(), input);
      expect(rich.maxLines, 1);
      expect(rich.overflow, TextOverflow.ellipsis);
      expect(rich.textAlign, TextAlign.right);
      expect(rich.textScaler.scale(10), 15);
      final spans = root.children!.cast<TextSpan>();
      expect(
        spans.any(
          (s) =>
              s.text!.contains('😀') &&
              s.style!.fontFamily == 'KaringColorEmoji',
        ),
        isTrue,
      );
      expect(
        spans.any(
          (s) => s.text!.contains('Ωbc') && s.style!.fontFamily == 'DejaVuTest',
        ),
        isTrue,
      );
      for (final span in spans) {
        expect(span.style!.fontSize, _plainStyle.fontSize);
        expect(span.style!.fontWeight, _plainStyle.fontWeight);
        expect(span.style!.letterSpacing, _plainStyle.letterSpacing);
        expect(span.style!.color, _plainStyle.color);
      }
      expect(tester.getSize(finder).width, lessThanOrEqualTo(90));
    },
    skip: !Platform.isLinux,
  );

  testWidgets('ordinary Latin and Greek match the regular text raster', (
    tester,
  ) async {
    const sample = 'Latin Ελληνικά 42 ❤︎';
    Future<Uint8List> snapshot(Widget child) async {
      final key = GlobalKey();
      await tester.pumpWidget(_frame(key, child));
      await tester.pump();
      return (await tester.runAsync(() => _pixels(key)))!;
    }

    final actual = await snapshot(const EmojiText(sample, style: _plainStyle));
    final reference = await snapshot(
      Builder(
        builder: (context) => RichText(
          textScaler: MediaQuery.of(context).textScaler,
          text: const TextSpan(
            children: [TextSpan(text: sample, style: _plainStyle)],
          ),
        ),
      ),
    );
    expect(actual, orderedEquals(reference));
  }, skip: !Platform.isLinux);
}
