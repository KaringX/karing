import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/local_image_provider.dart';

void main() {
  test('equality depends on path and scale', () {
    const a = LocalImageProvider('/does/not/exist/a.png');
    const b = LocalImageProvider('/does/not/exist/b.png');
    const a2 = LocalImageProvider('/does/not/exist/a.png');

    expect(a == a2, isTrue);
    expect(a.hashCode, a2.hashCode);
    expect(a == b, isFalse);
  });

  testWidgets('changing the local image path updates the decoration', (
    tester,
  ) async {
    Widget build(String path) {
      // Offstage keeps the box unpainted, so the image is never resolved.
      return Offstage(
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(image: LocalImageProvider(path)),
          ),
        ),
      );
    }

    await tester.pumpWidget(build('/does/not/exist/a.png'));
    await tester.pumpWidget(build('/does/not/exist/b.png'));

    final renderBox = tester.renderObject<RenderDecoratedBox>(
      find.byType(DecoratedBox, skipOffstage: false),
    );
    final decoration = renderBox.decoration as BoxDecoration;
    final provider = decoration.image!.image as LocalImageProvider;
    expect(provider.path, '/does/not/exist/b.png');
  });
}
