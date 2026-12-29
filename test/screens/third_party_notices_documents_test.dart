import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/third_party_notices_screen.dart';
import 'package:material_ui/material_ui.dart';

const documents = <(String, String)>[
  ('Karing — LICENSE.md', 'LICENSE.md'),
  ('GNU GPL 3.0', 'assets/licenses/GPL-3.0.txt'),
  ('CC BY 4.0', 'assets/licenses/CC-BY-4.0.txt'),
  ('Three.js r185 — MIT', 'assets/licenses/three.js-r185-MIT.txt'),
  ('core-js 3.6.5 — MIT', 'assets/licenses/core-js-3.6.5-MIT.txt'),
  ('Karing / Zashboard — SOURCES', 'assets/licenses/SOURCES.txt'),
  (
    'Noto Color Emoji / Noto Color Emoji Flags — SIL OFL 1.1',
    'assets/licenses/Noto-Emoji-OFL-1.1.txt',
  ),
];

class MissingBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async => throw FlutterError('missing $key');
}

Widget app({AssetBundle? bundle, double scale = 1}) {
  const screen = ThirdPartyNoticesScreen(
    title: 'Partial',
    scope: 'Not complete',
    registryLabel: 'Registry',
    zashboardLabel: 'Zashboard',
    loadError: 'Unable to load',
  );
  final result = MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(scale)),
      child: child!,
    ),
    home: screen,
  );
  return bundle == null
      ? result
      : DefaultAssetBundle(bundle: bundle, child: result);
}

void main() {
  setUp(() => rootBundle.clear());
  for (final (title, path) in documents) {
    testWidgets('loads complete offline asset $path and navigates back', (
      tester,
    ) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      final asset = await rootBundle.loadString(path);
      expect(asset, isNotEmpty);
      await tester.pumpWidget(app());
      await tester.scrollUntilVisible(
        find.text(title),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(
        tester.widget<SelectableText>(find.byType(SelectableText)).data,
        asset,
      );
      expect(find.bySemanticsLabel('Back'), findsWidgets);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
      await tester.pumpAndSettle();
      expect(find.text('Not complete'), findsOneWidget);
    });

    testWidgets('reports a load failure for $path', (tester) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      await tester.pumpWidget(app(bundle: MissingBundle()));
      await tester.scrollUntilVisible(
        find.text(title),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.text('Unable to load'), findsOneWidget);
      expect(find.byType(SelectableText), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
      await tester.pumpAndSettle();
      expect(find.text('Not complete'), findsOneWidget);
    });
  }
  testWidgets(
    'Noto copyright and uncertain provenance appear with OFL offline',
    (tester) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      await tester.pumpWidget(app());
      const title = 'Noto Color Emoji / Noto Color Emoji Flags — SIL OFL 1.1';
      await tester.scrollUntilVisible(
        find.text(title),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.textContaining('Copyright 2022 Google Inc.'), findsOneWidget);
      expect(find.textContaining('not byte-identical'), findsOneWidget);
      expect(find.textContaining('chain is unknown'), findsOneWidget);
      final ofl = await rootBundle.loadString(
        'assets/licenses/Noto-Emoji-OFL-1.1.txt',
      );
      expect(
        tester.widget<SelectableText>(find.byType(SelectableText)).data,
        ofl,
      );
    },
  );

  testWidgets('source paths and attribution are available offline', (
    tester,
  ) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    await tester.pumpWidget(app());
    const title = 'Karing / Zashboard — SOURCES';
    await tester.scrollUntilVisible(
      find.text(title),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    final text = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data!;
    expect(text, contains('Copyright 2022 Google Inc.'));
    expect(text, contains('assets/fonts/Emoji.ttf'));
    expect(text, contains('not byte-identical'));
    expect(text, contains('transformations are unknown'));
    expect(text, contains('assets/zashboard/THIRD_PARTY_NOTICES.md'));
    expect(text, contains('Solar System Scope'));
    expect(text, contains('not bundled'));
  });

  testWidgets('new document labels wrap at 320 px and 2x', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(scale: 2));
    for (final (title, _) in documents) {
      await tester.scrollUntilVisible(
        find.text(title),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      final paragraph = tester.renderObject<RenderParagraph>(
        find
            .descendant(of: find.text(title), matching: find.byType(RichText))
            .first,
      );
      expect(paragraph.didExceedMaxLines, isFalse, reason: title);
    }
  });

  testWidgets('long GPL text responds to keyboard scrolling', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    await rootBundle.loadString('assets/licenses/GPL-3.0.txt');
    await tester.pumpWidget(app());
    await tester.scrollUntilVisible(
      find.text('GNU GPL 3.0'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('GNU GPL 3.0'));
    await tester.pumpAndSettle();
    final scroll = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(SingleChildScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(scroll.position.maxScrollExtent, greaterThan(100));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(scroll.position.pixels, greaterThan(0));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(scroll.position.pixels, 0);
  });
}
