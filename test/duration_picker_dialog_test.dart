import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final field = find.byType(TextField);
  final en = AppLocale.en.buildSync().meta;
  final days = 'd(${en.days})';
  final hours = 'h(${en.hours})';
  final minutes = 'm(${en.minutes})';
  final seconds = 's(${en.seconds})';
  final milliseconds = 'ms(${en.milliseconds})';
  final dropdown = find.byType(DropdownButton<String>);

  Future<Future<DialogUtilsResult<Duration>?> Function()> open(
    WidgetTester tester,
    Duration? duration, {
    bool showDays = true,
    bool showHours = true,
    bool showMinutes = true,
    bool showSeconds = true,
    bool showMilliSeconds = false,
    bool showDisable = true,
  }) async {
    late Future<DialogUtilsResult<Duration>?> result;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () {
                  result = DialogUtils.showTimeIntervalPickerDialog(
                    context,
                    duration,
                    showDays: showDays,
                    showHours: showHours,
                    showMinutes: showMinutes,
                    showSeconds: showSeconds,
                    showMilliSeconds: showMilliSeconds,
                    showDisable: showDisable,
                  );
                },
                child: const Text('Open picker'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open picker'));
    await tester.pumpAndSettle();
    return () => result;
  }

  Future<void> choose(WidgetTester tester, String unit) async {
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text(unit).last);
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(ElevatedButton, label));
    await tester.pumpAndSettle();
  }

  testWidgets('Tolerance keeps 1500 ms when confirmed without edits', (
    tester,
  ) async {
    const original = Duration(milliseconds: 1500);
    final result = await open(
      tester,
      original,
      showDays: false,
      showHours: false,
      showMinutes: false,
      showMilliSeconds: true,
      showDisable: false,
    );
    await close(tester, en.ok);
    expect((await result())?.data, original);
  });

  for (final (original, count, unit) in [
    (const Duration(milliseconds: 1500), '1500', milliseconds),
    (const Duration(seconds: 90), '90', seconds),
    (const Duration(minutes: 90), '90', minutes),
    (const Duration(hours: 36), '36', hours),
    (const Duration(seconds: 120), '2', minutes),
    (Duration.zero, '0', days),
  ]) {
    testWidgets('Shows and preserves $original', (tester) async {
      final result = await open(tester, original, showMilliSeconds: true);
      expect(tester.widget<TextField>(field).controller!.text, count);
      expect(tester.widget<DropdownButton<String>>(dropdown).value, unit);
      await close(tester, en.ok);
      expect((await result())?.data, original);
    });
  }

  testWidgets('Only selects an offered unit even when a larger unit fits', (
    tester,
  ) async {
    const original = Duration(days: 1);
    final result = await open(
      tester,
      original,
      showDays: false,
      showHours: false,
      showMinutes: false,
      showDisable: false,
    );
    expect(tester.widget<TextField>(field).controller!.text, '86400');
    final button = tester.widget<DropdownButton<String>>(dropdown);
    expect(button.value, seconds);
    expect(button.items!.map((item) => item.value), [seconds]);
    await close(tester, en.ok);
    expect((await result())?.data, original);
  });

  for (final (original, showMs, label) in [
    (const Duration(milliseconds: 1500), false, '1500000 µs'),
    (const Duration(microseconds: 1), true, '1 µs'),
    (const Duration(microseconds: -1500001), true, '-1500001 µs'),
    (const Duration(seconds: 90), false, '90000000 µs'),
  ]) {
    testWidgets('Shows exact fallback and preserves $label', (tester) async {
      final result = await open(
        tester,
        original,
        showDays: false,
        showHours: false,
        showSeconds: false,
        showMilliSeconds: showMs,
      );
      expect(tester.widget<TextField>(field).controller!.text, isEmpty);
      expect(find.text(label), findsOneWidget);
      expect(
        tester.widget<DropdownButton<String>>(dropdown).value,
        showMs ? milliseconds : minutes,
      );
      await close(tester, en.ok);
      expect((await result())?.data, original);
    });
  }

  testWidgets('Reselecting the same unit leaves a fallback untouched', (
    tester,
  ) async {
    const original = Duration(microseconds: 250);
    final result = await open(tester, original);
    await choose(tester, seconds);
    await close(tester, en.ok);
    expect((await result())?.data, original);
  });

  testWidgets('Changing unit reinterprets the existing integer', (
    tester,
  ) async {
    final result = await open(tester, const Duration(seconds: 90));
    await choose(tester, minutes);
    await close(tester, en.ok);
    expect((await result())?.data, const Duration(minutes: 90));
  });

  testWidgets('Edits use the new value and unit', (tester) async {
    final result = await open(tester, const Duration(microseconds: 250));
    await choose(tester, minutes);
    await tester.enterText(field, '3');
    await close(tester, en.ok);
    expect((await result())?.data, const Duration(minutes: 3));
  });

  testWidgets('Changing unit without typing cannot round fallback', (
    tester,
  ) async {
    final result = await open(tester, const Duration(microseconds: 250));
    await choose(tester, minutes);
    await close(tester, en.ok);
    expect(await result(), isNull);
  });

  testWidgets('A null duration confirms Disable without numeric text', (
    tester,
  ) async {
    final result = await open(tester, null);
    expect(tester.widget<DropdownButton<String>>(dropdown).value, en.disable);
    await close(tester, en.ok);
    final confirmed = await result();
    expect(confirmed, isNotNull);
    expect(confirmed!.data, isNull);
  });

  testWidgets('Explicit Disable is distinct from Cancel', (tester) async {
    final result = await open(tester, const Duration(microseconds: 250));
    await choose(tester, en.disable);
    await close(tester, en.ok);
    final confirmed = await result();
    expect(confirmed, isNotNull);
    expect(confirmed!.data, isNull);
  });

  testWidgets('Null without Disable starts with a usable numeric unit', (
    tester,
  ) async {
    final result = await open(tester, null, showDisable: false);
    expect(tester.widget<DropdownButton<String>>(dropdown).value, days);
    await tester.enterText(field, '0');
    await close(tester, en.ok);
    expect((await result())?.data, Duration.zero);
  });

  testWidgets('Disable can be the only offered unit', (tester) async {
    final result = await open(
      tester,
      null,
      showDays: false,
      showHours: false,
      showMinutes: false,
      showSeconds: false,
    );
    expect(tester.widget<DropdownButton<String>>(dropdown).value, en.disable);
    await close(tester, en.ok);
    expect(await result(), isNotNull);
  });

  for (final disable in [false, true]) {
    testWidgets('Disable-only picker with a duration: explicit=$disable', (
      tester,
    ) async {
      const original = Duration(seconds: 1);
      final result = await open(
        tester,
        original,
        showDays: false,
        showHours: false,
        showMinutes: false,
        showSeconds: false,
      );
      expect(tester.widget<DropdownButton<String>>(dropdown).value, isNull);
      expect(find.text('1000000 µs'), findsOneWidget);
      expect(tester.widget<TextField>(field).enabled, isFalse);
      if (disable) {
        await choose(tester, en.disable);
      }
      await close(tester, en.ok);
      final confirmed = await result();
      expect(confirmed, isNotNull);
      expect(confirmed!.data, disable ? null : original);
    });
  }

  testWidgets('No offered units returns without opening an invalid picker', (
    tester,
  ) async {
    final result = await open(
      tester,
      null,
      showDays: false,
      showHours: false,
      showMinutes: false,
      showSeconds: false,
      showDisable: false,
    );
    expect(dropdown, findsNothing);
    expect(await result(), isNull);
  });

  testWidgets('Cancel discards edits and returns no result', (tester) async {
    final result = await open(tester, const Duration(seconds: 90));
    await tester.enterText(field, '42');
    await close(tester, en.cancel);
    expect(await result(), isNull);
  });

  testWidgets('Clearing a numeric value returns no result', (tester) async {
    final result = await open(tester, const Duration(seconds: 90));
    await tester.enterText(field, '');
    await close(tester, en.ok);
    expect(await result(), isNull);
  });

  testWidgets('Numeric overflow returns no wrapped duration', (tester) async {
    final result = await open(tester, const Duration(days: 1));
    await tester.enterText(field, '900000000000000');
    await close(tester, en.ok);
    expect(await result(), isNull);
  });
}
