import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final writes = <String>[];
  String? clipboard;
  var failClipboard = false;

  setUp(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
    writes.clear();
    clipboard = null;
    failClipboard = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            final text = (call.arguments as Map)['text'] as String;
            writes.add(text);
            if (failClipboard) {
              throw PlatformException(code: 'clipboard-unavailable');
            }
            clipboard = text;
            return null;
          }
          if (call.method == 'Clipboard.getData') {
            return {'text': clipboard};
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<BuildContext> host(WidgetTester tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (value) {
                context = value;
                return const Text('host');
              },
            ),
          ),
        ),
      ),
    );
    return context;
  }

  testWidgets('error alert copies its content and stays open until Ok', (
    tester,
  ) async {
    final context = await host(tester);
    const message = 'Error details\nsecond line';
    var completed = false;
    final result = DialogUtils.showAlertDialog(
      context,
      message,
      showCopy: true,
    ).then((_) => completed = true);
    await tester.pumpAndSettle();

    expect(find.text('Info'), findsOneWidget);
    expect(find.text(message), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Ok'), findsOneWidget);
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(writes, [message]);
    expect((await Clipboard.getData(Clipboard.kTextPlain))?.text, message);
    expect(find.byType(SimpleDialog), findsOneWidget);
    expect(completed, isFalse);

    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    await result;
    expect(completed, isTrue);
    expect(find.byType(SimpleDialog), findsNothing);
  });

  testWidgets('ordinary alert has no Copy by default', (tester) async {
    final context = await host(tester);
    final result = DialogUtils.showAlertDialog(context, 'Ordinary alert');
    await tester.pumpAndSettle();
    expect(find.text('Ordinary alert'), findsOneWidget);
    expect(find.text('Copy'), findsNothing);
    expect(find.text('Ok'), findsOneWidget);
    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    await result;
    expect(find.byType(SimpleDialog), findsNothing);
    expect(writes, isEmpty);
  });

  testWidgets('confirm copies without closing and Cancel returns false', (
    tester,
  ) async {
    final context = await host(tester);
    const message = 'Confirm details\nsecond line';
    var completed = false;
    final result =
        DialogUtils.showConfirmDialog(context, message, showCopy: true).then((
          value,
        ) {
          completed = true;
          return value;
        });
    await tester.pumpAndSettle();
    expect(find.text(message), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(writes, [message]);
    expect((await Clipboard.getData(Clipboard.kTextPlain))?.text, message);
    expect(find.byType(SimpleDialog), findsOneWidget);
    expect(completed, isFalse);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await result, isFalse);
    expect(completed, isTrue);
    expect(find.byType(SimpleDialog), findsNothing);
  });

  testWidgets('ordinary confirmation has no Copy and Ok returns true', (
    tester,
  ) async {
    final context = await host(tester);
    final result = DialogUtils.showConfirmDialog(context, 'Confirm normally');
    await tester.pumpAndSettle();
    expect(find.text('Confirm normally'), findsOneWidget);
    expect(find.text('Copy'), findsNothing);
    expect(find.text('Cancel'), findsOneWidget);
    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    expect(await result, isTrue);
    expect(find.byType(SimpleDialog), findsNothing);
    expect(writes, isEmpty);
  });

  testWidgets('clipboard error leaves alert open until Ok', (tester) async {
    final context = await host(tester);
    failClipboard = true;
    var completed = false;
    final result = DialogUtils.showAlertDialog(
      context,
      'Clipboard failure',
      showCopy: true,
    ).then((_) => completed = true);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(writes, ['Clipboard failure']);
    expect(clipboard, isNull);
    expect(tester.takeException(), isNull);
    expect(find.byType(SimpleDialog), findsOneWidget);
    expect(completed, isFalse);
    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    await result;
    expect(completed, isTrue);
    expect(find.byType(SimpleDialog), findsNothing);
  });

  testWidgets('error alert remains usable on narrow screens with large text', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(240, 700);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    late BuildContext context;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Scaffold(
            body: Builder(
              builder: (c) {
                context = c;
                return const Text('host');
              },
            ),
          ),
        ),
      ),
    );
    final result = DialogUtils.showAlertDialog(
      context,
      'Network unavailable',
      showCopy: true,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Copy'), findsOneWidget);
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(writes, ['Network unavailable']);
    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    await result;
  });

  testWidgets(
    'error confirmation remains usable on narrow screens with large text',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(240, 700);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      late BuildContext context;
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: Scaffold(
              body: Builder(
                builder: (c) {
                  context = c;
                  return const Text('host');
                },
              ),
            ),
          ),
        ),
      );
      final result = DialogUtils.showConfirmDialog(
        context,
        'Network failure',
        showCopy: true,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Copy'), findsOneWidget);
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
      expect(writes, ['Network failure']);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
    },
  );

  testWidgets('permission snackbar copies the full message', (tester) async {
    final context = await host(tester);
    const message = 'Camera access is required';
    DialogUtils.showCopyableSnackBar(context, message);
    await tester.pumpAndSettle();
    expect(find.text(message), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
    expect(writes, isEmpty);
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();
    expect(writes, [message]);
    expect((await Clipboard.getData(Clipboard.kTextPlain))?.text, message);
    expect(find.byType(SnackBar), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('permission snackbar can be closed without copying', (
    tester,
  ) async {
    final context = await host(tester);
    DialogUtils.showCopyableSnackBar(context, 'Camera permission denied');
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
    expect(writes, isEmpty);
  });

  testWidgets(
    'permission snackbar remains usable on narrow large-text screens',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(240, 700);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      late BuildContext context;
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: Scaffold(
              body: Builder(
                builder: (c) {
                  context = c;
                  return const Text('host');
                },
              ),
            ),
          ),
        ),
      );
      DialogUtils.showCopyableSnackBar(
        context,
        'Camera permission is required',
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Copy'), findsOneWidget);
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
      expect(writes, ['Camera permission is required']);
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsNothing);
    },
  );

  testWidgets(
    'clipboard failure leaves permission snackbar available for retry',
    (tester) async {
      final context = await host(tester);
      failClipboard = true;
      DialogUtils.showCopyableSnackBar(context, 'Camera permission denied');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(clipboard, isNull);
      failClipboard = false;
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();
      expect(clipboard, 'Camera permission denied');
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
    },
  );

  testWidgets('copyable permission snackbar waits for an explicit close', (
    tester,
  ) async {
    final context = await host(tester);
    DialogUtils.showCopyableSnackBar(context, 'Camera permission denied');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 20));
    expect(find.byType(SnackBar), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('permission snackbar actions respect custom theme colors', (
    tester,
  ) async {
    late BuildContext context;
    const actionColor = Color(0xff00ff00);
    const closeColor = Color(0xffffaa00);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: ThemeData(
            snackBarTheme: const SnackBarThemeData(
              actionTextColor: actionColor,
              closeIconColor: closeColor,
            ),
          ),
          home: Scaffold(
            body: Builder(
              builder: (c) {
                context = c;
                return const Text('host');
              },
            ),
          ),
        ),
      ),
    );
    DialogUtils.showCopyableSnackBar(context, 'Camera permission denied');
    await tester.pumpAndSettle();
    final button = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Copy'),
    );
    expect(
      button.style!.foregroundColor!.resolve(<WidgetState>{}),
      actionColor,
    );
    final close = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.close),
        matching: find.byType(IconButton),
      ),
    );
    expect(close.color, closeColor);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
  });
}
