import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/widgets/file_content_search_viewer.dart';

void main() {
  late FileSearchTextController content;
  late ScrollController scroll;

  setUp(() {
    content = FileSearchTextController();
    scroll = ScrollController();
  });

  tearDown(() {
    content.dispose();
    scroll.dispose();
  });

  Future<void> open(WidgetTester tester, String text) async {
    content.text = text;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 350,
            child: FileContentSearchViewer(
              controller: content,
              scrollController: scroll,
              searchLabel: 'Search displayed content',
              previousLabel: 'Previous match',
              nextLabel: 'Next match',
              noMatchesLabel: 'No matches',
              matchNumberLabel: (n) => 'Match $n',
              caseSensitiveLabel: 'Case-sensitive literal search',
              loadingLabel: 'Loading',
              textStyle: const TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> query(WidgetTester tester, String text) async {
    await tester.enterText(
      find.byKey(const ValueKey('file-search-query')),
      text,
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
  }

  String? highlighted(WidgetTester tester) {
    final field = find.byWidgetPredicate(
      (w) => w is TextField && w.controller == content,
    );
    final span = content.buildTextSpan(
      context: tester.element(field),
      style: const TextStyle(),
      withComposing: false,
    );
    final children = span.children;
    return children == null ? null : (children[1] as TextSpan).text;
  }

  testWidgets('literal search, feedback, query changes and clear', (
    tester,
  ) async {
    await open(tester, 'alpha A.B alpha\nsecond');
    await query(tester, 'A.B');
    expect(find.text('Match 1'), findsOneWidget);
    expect(highlighted(tester), 'A.B');
    await query(tester, 'a.b');
    expect(
      find.text('No matches'),
      findsOneWidget,
    ); // case sensitive, not a regex
    expect(highlighted(tester), isNull);
    await query(tester, '');
    expect(find.text('No matches'), findsNothing);
    await query(tester, 'alpha');
    await tester.tap(find.byTooltip('Clear text'));
    await tester.pump();
    expect(highlighted(tester), isNull);
    expect(find.text('Match 1'), findsNothing);
  });

  testWidgets(
    'overlapping matches navigate and wrap; user selection survives',
    (tester) async {
      await open(tester, 'ababa');
      content.selection = const TextSelection(baseOffset: 1, extentOffset: 3);
      await query(tester, 'aba');
      expect(
        content.selection,
        const TextSelection(baseOffset: 1, extentOffset: 3),
      );
      TextSpan span() => content.buildTextSpan(
        context: tester.element(find.byType(Scaffold)),
        style: const TextStyle(),
        withComposing: false,
      );
      expect((span().children![0] as TextSpan).text, '');
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      expect((span().children![0] as TextSpan).text, 'ab');
      expect(find.text('Match 2'), findsOneWidget);
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      expect((span().children![0] as TextSpan).text, '');
      await tester.tap(find.byTooltip('Previous match'));
      await tester.pump();
      expect((span().children![0] as TextSpan).text, 'ab');
      expect(find.text('Match 2'), findsOneWidget);
    },
  );

  testWidgets('status occupies its own space above matched content', (
    tester,
  ) async {
    await open(tester, 'needle at the very top');
    await query(tester, 'needle');
    final status = tester.getRect(find.text('Match 1'));
    final field = tester.getRect(
      find.byWidgetPredicate((w) => w is TextField && w.controller == content),
    );
    expect(status.bottom, lessThanOrEqualTo(field.top));
    expect(highlighted(tester), 'needle');
  });

  testWidgets(
    'backward wrap counts overlapping positions and rebuilds retain ordinal',
    (tester) async {
      await open(tester, 'aaaaa');
      await query(tester, 'aa');
      await tester.tap(find.byTooltip('Previous match'));
      await tester.pump();
      expect(find.text('Match 4'), findsOneWidget);
      for (var i = 0; i < 5; i++) {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(
              brightness: i.isEven ? Brightness.dark : Brightness.light,
            ),
            home: Scaffold(
              body: SizedBox(
                height: 350,
                child: FileContentSearchViewer(
                  controller: content,
                  scrollController: scroll,
                  searchLabel: 'Search displayed content',
                  previousLabel: 'Previous match',
                  nextLabel: 'Next match',
                  noMatchesLabel: 'No matches',
                  matchNumberLabel: (n) => 'Match $n',
                  caseSensitiveLabel: 'Case-sensitive literal search',
                  loadingLabel: 'Loading',
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        );
        expect(find.text('Match 4'), findsOneWidget);
      }
      await tester.tap(find.byTooltip('Previous match'));
      await tester.pump();
      expect(find.text('Match 3'), findsOneWidget);
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      expect(find.text('Match 4'), findsOneWidget);
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      expect(find.text('Match 1'), findsOneWidget);
    },
  );

  testWidgets('navigation scrolls the actual text field to a distant match', (
    tester,
  ) async {
    await open(
      tester,
      '${List.filled(160, 'line of text').join('\n')}\nlast-needle',
    );
    await query(tester, 'last-needle');
    expect(scroll.offset, greaterThan(0));
    final editable = tester.state<EditableTextState>(
      find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is TextField && w.controller == content,
        ),
        matching: find.byType(EditableText),
      ),
    );
    final rect = editable.renderEditable.getLocalRectForCaret(
      TextPosition(offset: content.text.indexOf('last-needle')),
    );
    final top = editable.renderEditable.localToGlobal(rect.topLeft).dy;
    final viewport = tester.getRect(
      find.byWidgetPredicate((w) => w is TextField && w.controller == content),
    );
    expect(top, inInclusiveRange(viewport.top, viewport.bottom));
  });

  testWidgets(
    'content changes restart search; pending callbacks are safe on disposal',
    (tester) async {
      await open(tester, 'needle');
      await query(tester, 'needle');
      content.text = 'replacement';
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('No matches'), findsOneWidget);
      content.text = 'new needle';
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump();
      expect(highlighted(tester), 'needle');
      await tester.enterText(
        find.byKey(const ValueKey('file-search-query')),
        'other',
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'visible result moves both directions and wraps across long content',
    (tester) async {
      await open(
        tester,
        'needle\n${List.filled(140, 'long line').join('\n')}\nneedle',
      );
      await query(tester, 'needle');
      expect(scroll.offset, 0);
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      final bottom = scroll.offset;
      expect(bottom, greaterThan(100));
      await tester.tap(find.byTooltip('Next match'));
      await tester.pump();
      expect(scroll.offset, lessThan(bottom));
      await tester.tap(find.byTooltip('Previous match'));
      await tester.pump();
      expect(scroll.offset, greaterThan(100));
    },
  );

  testWidgets(
    'normal selection and clipboard copy work with search highlight',
    (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied =
                (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await open(tester, 'alpha beta');
      await query(tester, 'beta');
      final field = find.byWidgetPredicate(
        (w) => w is TextField && w.controller == content,
      );
      await tester.tap(field);
      await tester.pump();
      content.selection = const TextSelection(baseOffset: 0, extentOffset: 5);
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      expect(copied, 'alpha');
      expect(highlighted(tester), 'beta');
    },
  );

  testWidgets('latest input wins when query changes before debounce', (
    tester,
  ) async {
    await open(tester, 'one two');
    await tester.enterText(
      find.byKey(const ValueKey('file-search-query')),
      'missing',
    );
    await tester.pump(const Duration(milliseconds: 50));
    await tester.enterText(
      find.byKey(const ValueKey('file-search-query')),
      'two',
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
    expect(highlighted(tester), 'two');
    expect(find.text('No matches'), findsNothing);
  });

  testWidgets(
    'IME search keeps focus, reports distinct ordinal and disables correction',
    (tester) async {
      await open(tester, 'aba aba');
      await query(tester, 'aba');
      final field = tester.widget<TextField>(
        find.byKey(const ValueKey('file-search-query')),
      );
      expect(field.autocorrect, isFalse);
      expect(field.enableSuggestions, isFalse);
      expect(field.textCapitalization, TextCapitalization.none);
      expect(field.decoration!.labelText, contains('Case-sensitive'));
      expect(find.text('Match 1'), findsOneWidget);
      final semantics = tester.ensureSemantics();
      expect(
        tester.getSemantics(find.text('Match 1')),
        matchesSemantics(label: 'Match 1', isLiveRegion: true),
      );
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();
      expect(find.text('Match 2'), findsOneWidget);
      expect(
        tester.getSemantics(find.text('Match 2')),
        matchesSemantics(label: 'Match 2', isLiveRegion: true),
      );
      final editable = tester.state<EditableTextState>(
        find.descendant(
          of: find.byKey(const ValueKey('file-search-query')),
          matching: find.byType(EditableText),
        ),
      );
      expect(editable.widget.focusNode.hasFocus, isTrue);
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();
      expect(find.text('Match 1'), findsOneWidget);
      semantics.dispose();
    },
  );

  testWidgets(
    'loading suppresses false results and preserves unchanged match',
    (tester) async {
      content.text = 'aba aba';
      var loading = false;
      late StateSetter update;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                update = setState;
                return FileContentSearchViewer(
                  controller: content,
                  scrollController: scroll,
                  searchLabel: 'Search',
                  previousLabel: 'Previous',
                  nextLabel: 'Next',
                  noMatchesLabel: 'No matches',
                  matchNumberLabel: (n) => 'Match $n',
                  caseSensitiveLabel: 'Case-sensitive',
                  loadingLabel: 'Loading',
                  isLoading: loading,
                  textStyle: const TextStyle(),
                );
              },
            ),
          ),
        ),
      );
      await query(tester, 'aba');
      await tester.tap(find.byTooltip('Next'));
      await tester.pump();
      expect(find.text('Match 2'), findsOneWidget);
      update(() => loading = true);
      await tester.pump();
      expect(find.text('Loading'), findsOneWidget);
      expect(find.text('No matches'), findsNothing);
      await tester.pump(const Duration(seconds: 1));
      update(() => loading = false);
      await tester.pump();
      expect(find.text('Match 2'), findsOneWidget);
      update(() => loading = true);
      await tester.pump();
      content.text = '';
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('No matches'), findsNothing);
      content.text = 'not here';
      update(() => loading = false);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('No matches'), findsOneWidget);
    },
  );

  testWidgets('owner can dispose controllers before the child is unmounted', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: _OwnedViewer()));
    await tester.enterText(
      find.byKey(const ValueKey('file-search-query')),
      'needle',
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
  });
}

class _OwnedViewer extends StatefulWidget {
  const _OwnedViewer();
  @override
  State<_OwnedViewer> createState() => _OwnedViewerState();
}

class _OwnedViewerState extends State<_OwnedViewer> {
  final content = FileSearchTextController()..text = 'needle';
  final scroll = ScrollController();
  @override
  void dispose() {
    content.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: FileContentSearchViewer(
      controller: content,
      scrollController: scroll,
      searchLabel: 'Search',
      previousLabel: 'Previous',
      nextLabel: 'Next',
      noMatchesLabel: 'None',
      matchNumberLabel: (n) => 'Match $n',
      caseSensitiveLabel: 'Case-sensitive literal search',
      loadingLabel: 'Loading',
      textStyle: const TextStyle(),
    ),
  );
}
