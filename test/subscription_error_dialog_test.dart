import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/subscription_error_dialog.dart';
import 'package:karing/screens/subscription_error_hint.dart';

class _RouteObserver extends NavigatorObserver {
  final List<RouteSettings> pushed = [];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushed.add(route.settings);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secret = 'https://example.invalid/sub?token=TOP_SECRET_123';
  late List<String?> clipboardWrites;
  late List<Object?> announcements;
  late _RouteObserver routes;
  final t = Translations();

  setUp(() {
    clipboardWrites = [];
    announcements = [];
    routes = _RouteObserver();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            final data = call.arguments as Map<dynamic, dynamic>;
            clipboardWrites.add(data['text'] as String?);
          }
          return null;
        });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<Object?>(SystemChannels.accessibility, (
          message,
        ) async {
          announcements.add(message);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<Object?>(
          SystemChannels.accessibility,
          null,
        );
  });

  Future<void> open(
    WidgetTester tester,
    String raw, {
    bool largeText = false,
    bool isLocalFile = false,
  }) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorObservers: [routes],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: largeText
                  ? const TextScaler.linear(2)
                  : const TextScaler.linear(1),
            ),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => showSubscriptionErrorDialog(
                    context,
                    raw,
                    isLocalFile: isLocalFile,
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  String semanticsLabels(WidgetTester tester) {
    // ignore: deprecated_member_use
    final root = tester
        .binding
        .renderViews
        .first
        .owner!
        .semanticsOwner!
        .rootSemanticsNode!;
    final labels = <String>[];
    void visit(SemanticsNode node) {
      labels.add(node.label);
      labels.add(node.value);
      labels.add(node.hint);
      node.visitChildren((child) {
        visit(child);
        return true;
      });
    }

    visit(root);
    return labels.join('\n');
  }

  testWidgets(
    'initial view, semantics, announcements and ordinary copy are safe',
    (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, secret);
      final hint = subscriptionErrorHint(secret, t);
      expect(find.text(hint), findsOneWidget);
      expect(find.text(t.meta.subscriptionDetailsHidden), findsOneWidget);
      expect(find.textContaining(secret), findsNothing);
      expect(semanticsLabels(tester), isNot(contains(secret)));
      expect(announcements.toString(), isNot(contains(secret)));
      expect(
        routes.pushed.map((s) => '${s.name} ${s.arguments}').join(),
        isNot(contains(secret)),
      );

      await tester.tap(find.text(t.meta.copy));
      await tester.pump();
      expect(clipboardWrites, ['$hint\n\n${t.meta.subscriptionDetailsHidden}']);
      expect(clipboardWrites.single, isNot(contains(secret)));
      await tester.tap(find.text(t.meta.close));
      await tester.pumpAndSettle();
      expect(find.text(t.meta.subscriptionDetailsHidden), findsNothing);
      semantics.dispose();
    },
  );

  testWidgets('cancel and dismiss confirmation keep original hidden', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await open(tester, secret);
    await tester.tap(find.text(t.meta.subscriptionShowOriginal));
    await tester.pumpAndSettle();
    expect(find.text(t.meta.subscriptionRevealWarning), findsOneWidget);
    expect(find.textContaining(secret), findsNothing);
    expect(semanticsLabels(tester), isNot(contains(secret)));
    await tester.tap(find.text(t.meta.cancel));
    await tester.pumpAndSettle();
    expect(find.byType(SelectableText), findsNothing);
    expect(find.text(t.meta.subscriptionCopyOriginal), findsNothing);
    expect(clipboardWrites, isEmpty);

    await tester.tap(find.text(t.meta.subscriptionShowOriginal));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SelectableText), findsNothing);
    expect(semanticsLabels(tester), isNot(contains(secret)));
    semantics.dispose();
  });

  testWidgets('confirmed reveal is selectable, scrollable and copied in full', (
    tester,
  ) async {
    final raw = '$secret\n${List.filled(400, 'long detail').join('\n')}\nEND';
    final semantics = tester.ensureSemantics();
    await open(tester, raw);
    await tester.tap(find.text(t.meta.subscriptionShowOriginal));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.meta.ok));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SelectableText>(find.byType(SelectableText)).data,
      raw,
    );
    expect(semanticsLabels(tester), contains(secret));
    final scrollable = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(Scrollable),
    );
    expect(scrollable, findsWidgets);
    final state = tester.state<ScrollableState>(scrollable.first);
    final before = state.position.pixels;
    await tester.drag(scrollable.first, const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(state.position.pixels, greaterThan(before));

    await tester.ensureVisible(find.text(t.meta.subscriptionCopyOriginal));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.meta.subscriptionCopyOriginal));
    await tester.pump();
    expect(clipboardWrites.last, raw);
    await tester.ensureVisible(find.text(t.meta.copy));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.meta.copy));
    await tester.pump();
    expect(
      clipboardWrites.last,
      '${subscriptionErrorHint(raw, t)}\n\n${t.meta.subscriptionDetailsHidden}',
    );
    expect(clipboardWrites.last, isNot(contains(secret)));
    semantics.dispose();
  });

  testWidgets('local file failures do not imply a subscription link', (
    tester,
  ) async {
    await open(tester, 'FormatException: $secret', isLocalFile: true);
    expect(find.text(t.meta.addFailed(p: '')), findsOneWidget);
    expect(find.text(t.meta.subscriptionHintContent), findsNothing);
    expect(find.textContaining(secret), findsNothing);
    await tester.tap(find.text(t.meta.copy));
    await tester.pump();
    expect(clipboardWrites.single, isNot(contains(secret)));
  });

  testWidgets(
    'removing dialog while confirmation is open does not set state after dispose',
    (tester) async {
      await open(tester, secret);
      await tester.tap(find.text(t.meta.subscriptionShowOriginal));
      await tester.pumpAndSettle();
      // Unmount both routes while the confirmation's Future is still pending.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'tiny 240x320 dialog at 2x text scrolls all actions and keeps raw private',
    (tester) async {
      tester.view.devicePixelRatio = 2;
      tester.view.physicalSize = const Size(480, 640);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final raw =
          '$secret\n${List.filled(160, 'long raw detail').join('\n')}\nEND-OF-RAW';
      final semantics = tester.ensureSemantics();
      await open(tester, raw, largeText: true);
      expect(tester.takeException(), isNull);
      expect(find.byType(SelectableText), findsNothing);
      expect(semanticsLabels(tester), isNot(contains(secret)));
      expect(announcements.toString(), isNot(contains(secret)));

      Future<void> tapVisible(String label) async {
        final button = find.text(label);
        final scrollable = find
            .descendant(
              of: find.byType(AlertDialog).last,
              matching: find.byType(Scrollable),
            )
            .first;
        final direction =
            tester.getCenter(button).dy < tester.getCenter(scrollable).dy
            ? -300.0
            : 300.0;
        await tester.scrollUntilVisible(
          button,
          direction,
          scrollable: scrollable,
          maxScrolls: 200,
        );
        await tester.pumpAndSettle();
        await tester.tap(button);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await tapVisible(t.meta.copy);
      expect(clipboardWrites.last, isNot(contains(secret)));
      await tapVisible(t.meta.subscriptionShowOriginal);
      expect(find.text(t.meta.subscriptionRevealWarning), findsOneWidget);
      expect(find.byType(SelectableText), findsNothing);
      expect(semanticsLabels(tester), isNot(contains(secret)));
      await tapVisible(t.meta.cancel);
      expect(find.byType(SelectableText), findsNothing);

      await tapVisible(t.meta.subscriptionShowOriginal);
      expect(find.text(t.meta.subscriptionRevealWarning), findsOneWidget);
      await tapVisible(t.meta.ok);
      expect(
        tester.widget<SelectableText>(find.byType(SelectableText)).data,
        raw,
      );
      final scrollable = find
          .descendant(
            of: find.byType(AlertDialog),
            matching: find.byType(Scrollable),
          )
          .first;
      final state = tester.state<ScrollableState>(scrollable);
      final before = state.position.pixels;
      await tester.drag(scrollable, const Offset(0, -100));
      await tester.pumpAndSettle();
      expect(state.position.pixels, greaterThan(before));
      expect(
        state.position.maxScrollExtent,
        greaterThan(state.position.pixels),
      );
      await tapVisible(t.meta.subscriptionCopyOriginal);
      expect(clipboardWrites.last, raw);
      await tapVisible(t.meta.copy);
      expect(
        clipboardWrites.last,
        '${subscriptionErrorHint(raw, t)}\n\n${t.meta.subscriptionDetailsHidden}',
      );
      expect(clipboardWrites.last, isNot(contains(secret)));
      await tapVisible(t.meta.close);
      expect(find.byType(AlertDialog), findsNothing);
      semantics.dispose();
    },
  );
}
