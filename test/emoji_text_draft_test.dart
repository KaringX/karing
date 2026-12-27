import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/widgets/text.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Linux EmojiText keeps original text and routes emoji runs', (
    tester,
  ) async {
    if (!Platform.isLinux) return;
    const input = 'A Ω 😀 ❤︎ ❤️ 🇺🇸 👩‍💻 👍🏽 1️⃣';
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: EmojiText(input))),
    );
    final rich = tester.widget<RichText>(
      find.descendant(
        of: find.byType(EmojiText),
        matching: find.byType(RichText),
      ),
    );
    final root = rich.text as TextSpan;
    expect(root.toPlainText(), input);
    final spans = root.children!.cast<TextSpan>();
    expect(
      spans.any(
        (span) =>
            span.text!.contains('😀') &&
            span.style?.fontFamily == 'KaringColorEmoji',
      ),
      isTrue,
    );
    expect(
      spans.any(
        (span) =>
            span.text!.contains('❤︎') &&
            span.style?.fontFamily != 'KaringColorEmoji',
      ),
      isTrue,
    );
    expect(
      spans.any(
        (span) =>
            span.text!.contains('❤️') &&
            span.style?.fontFamily == 'KaringColorEmoji',
      ),
      isTrue,
    );
    expect(
      spans.any(
        (span) =>
            span.text!.contains('🇺🇸') &&
            span.style?.fontFamily == 'KaringColorEmoji',
      ),
      isTrue,
    );
  });
}
