import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/third_party_notices_screen.dart';
import 'package:material_ui/material_ui.dart';

class _MissingBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async => throw FlutterError('missing');
}

Widget notices(
  String title,
  String scope,
  String registry,
  String attribution,
  String error,
) => ThirdPartyNoticesScreen(
  title: title,
  scope: scope,
  registryLabel: registry,
  zashboardLabel: attribution,
  loadError: error,
);
Future<void> key(WidgetTester t, LogicalKeyboardKey key) async {
  await t.sendKeyEvent(key);
  await t.pump(const Duration(milliseconds: 100));
}

TextDirection directionFor(AppLocale locale) =>
    {AppLocale.ar, AppLocale.fa, AppLocale.ur}.contains(locale)
    ? TextDirection.rtl
    : TextDirection.ltr;

void main() {
  setUp(() => rootBundle.clear());
  testWidgets(
    'arrows scroll and reach Back, select actually pops attribution',
    (t) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      addTearDown(() async {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
      });
      await t.pumpWidget(
        Shortcuts(
          shortcuts: const {
            SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
          },
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  autofocus: true,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => notices(
                        'Partial',
                        'Scope',
                        'Registry',
                        'Zashboard',
                        'Error',
                      ),
                    ),
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      );
      await key(t, LogicalKeyboardKey.select);
      await t.pumpAndSettle();
      for (var i = 0; i < 3; i++) {
        await key(t, LogicalKeyboardKey.arrowDown);
      }
      await key(t, LogicalKeyboardKey.select);
      await t.pumpAndSettle();
      final scroll = t.state<ScrollableState>(
        find
            .descendant(
              of: find.byType(SingleChildScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(scroll.position.maxScrollExtent, greaterThan(0));
      await key(t, LogicalKeyboardKey.arrowDown);
      expect(scroll.position.pixels, greaterThan(0));
      for (var i = 0; i < 20; i++) {
        await key(t, LogicalKeyboardKey.arrowUp);
      }
      expect(scroll.position.pixels, 0);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'notice back');
      await key(t, LogicalKeyboardKey.arrowDown);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'notice scroll');
      await key(t, LogicalKeyboardKey.arrowDown);
      expect(scroll.position.pixels, greaterThan(0));
      for (var i = 0; i < 20; i++) {
        await key(t, LogicalKeyboardKey.arrowUp);
      }
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'notice back');
      await key(t, LogicalKeyboardKey.select);
      await t.pumpAndSettle();
      expect(find.text('Registry'), findsOneWidget);
      expect(find.textContaining('Solar System Scope'), findsNothing);
      for (var i = 0; i < 4; i++) {
        await key(t, LogicalKeyboardKey.arrowUp);
      }
      await key(t, LogicalKeyboardKey.select);
      await t.pumpAndSettle();
      expect(find.text('Open'), findsOneWidget);
    },
  );
  testWidgets('remote escapes focused selectable text and still scrolls', (
    t,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    addTearDown(() async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(milliseconds: 2));
    });
    await t.pumpWidget(
      Shortcuts(
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
        },
        child: MaterialApp(
          home: notices('Partial', 'Scope', 'Registry', 'Zashboard', 'Error'),
        ),
      ),
    );
    await t.tap(find.text('Zashboard'));
    await t.pumpAndSettle();
    final scroll = t.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(SingleChildScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(scroll.position.maxScrollExtent, greaterThan(0));
    for (var i = 0; i < 20; i++) {
      await key(t, LogicalKeyboardKey.arrowDown);
    }
    expect(scroll.position.pixels, scroll.position.maxScrollExtent);
    final editor = t.widget<EditableText>(find.byType(EditableText));
    for (var i = 0; i < 8 && !editor.focusNode.hasPrimaryFocus; i++) {
      await key(t, LogicalKeyboardKey.tab);
    }
    expect(editor.focusNode.hasPrimaryFocus, isTrue);
    await t.sendKeyDownEvent(LogicalKeyboardKey.arrowUp);
    await t.pump();
    final firstUp = scroll.position.pixels;
    expect(firstUp, lessThan(scroll.position.maxScrollExtent));
    expect(editor.focusNode.hasPrimaryFocus, isTrue);
    await t.sendKeyRepeatEvent(LogicalKeyboardKey.arrowUp);
    await t.pump();
    final movedUp = scroll.position.pixels;
    expect(movedUp, lessThan(firstUp));
    await t.sendKeyUpEvent(LogicalKeyboardKey.arrowUp);
    await key(t, LogicalKeyboardKey.arrowDown);
    expect(scroll.position.pixels, greaterThan(movedUp));
    for (var i = 0; i < 25; i++) {
      await key(t, LogicalKeyboardKey.arrowUp);
    }
    expect(scroll.position.pixels, scroll.position.minScrollExtent);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'notice back');
    await key(t, LogicalKeyboardKey.select);
    await t.pumpAndSettle();
    expect(find.text('Registry'), findsOneWidget);
    expect(find.byType(EditableText), findsNothing);
  });
  testWidgets('mouse can select attribution text', (t) async {
    addTearDown(() async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(milliseconds: 2));
    });
    await t.pumpWidget(
      MaterialApp(
        home: notices('Partial', 'Scope', 'Registry', 'Zashboard', 'Error'),
      ),
    );
    await t.tap(find.text('Zashboard'));
    await t.pumpAndSettle();
    final editable = find.byType(EditableText);
    final editor = t.widget<EditableText>(editable);
    final start = t.getTopLeft(editable) + const Offset(10, 10);
    final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: start);
    await mouse.down(start);
    await mouse.moveBy(const Offset(100, 0));
    await mouse.up();
    await t.pump();
    expect(editor.focusNode.hasPrimaryFocus, isTrue);
    expect(editor.controller.selection.isCollapsed, isFalse);
    expect(editor.controller.selection.isValid, isTrue);
    await mouse.removePointer();
  });
  testWidgets(
    'all locale titles and entries are untruncated at 320 logical pixels and 2x',
    (t) async {
      t.view.physicalSize = const Size(320, 640);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      addTearDown(() async {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
      });
      for (final locale in AppLocale.values) {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
        final a = (await t.runAsync(() => locale.build()))!.AboutScreen;
        Widget wrap(Widget child) => MaterialApp(
          builder: (context, child) => Directionality(
            textDirection: directionFor(locale),
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
          ),
          home: child,
        );
        await t.pumpWidget(
          wrap(
            Scaffold(
              body: ThirdPartyNoticesEntry(
                label: a.thirdPartyNotices,
                onTap: () {},
              ),
            ),
          ),
        );
        expect(
          Directionality.of(t.element(find.text(a.thirdPartyNotices))),
          directionFor(locale),
          reason: 'direction ${locale.name}',
        );
        var p = t.renderObject<RenderParagraph>(
          find
              .descendant(
                of: find.text(a.thirdPartyNotices),
                matching: find.byType(RichText),
              )
              .first,
        );
        expect(p.didExceedMaxLines, isFalse, reason: 'entry ${locale.name}');
        await t.pumpWidget(
          wrap(
            notices(
              a.thirdPartyNotices,
              a.thirdPartyNoticesScope,
              a.flutterLicenseRegistry,
              a.zashboardAttribution,
              a.noticeLoadError,
            ),
          ),
        );
        await t.pumpAndSettle();
        p = t.renderObject<RenderParagraph>(
          find
              .descendant(
                of: find.text(a.thirdPartyNotices),
                matching: find.byType(RichText),
              )
              .first,
        );
        expect(p.didExceedMaxLines, isFalse, reason: 'title ${locale.name}');
        for (final label in [
          a.thirdPartyNoticesScope,
          a.flutterLicenseRegistry,
          a.zashboardAttribution,
        ]) {
          await t.scrollUntilVisible(
            find.text(label),
            120,
            scrollable: find.byType(Scrollable).first,
          );
          await t.pumpAndSettle();
          final paragraph = t.renderObject<RenderParagraph>(
            find
                .descendant(
                  of: find.text(label),
                  matching: find.byType(RichText),
                )
                .first,
          );
          expect(
            paragraph.didExceedMaxLines,
            isFalse,
            reason: 'body ${locale.name}: $label',
          );
          expect(
            paragraph.getBoxesForSelection(
              TextSelection(
                baseOffset: label.length - label.characters.last.length,
                extentOffset: label.length,
              ),
            ),
            isNotEmpty,
            reason: locale.name,
          );
        }
        await t.tap(find.text(a.zashboardAttribution));
        await t.pumpAndSettle();
        final attributionTitle = t.renderObject<RenderParagraph>(
          find
              .descendant(
                of: find.text(a.zashboardAttribution),
                matching: find.byType(RichText),
              )
              .first,
        );
        expect(
          attributionTitle.didExceedMaxLines,
          isFalse,
          reason: 'attribution ${locale.name}',
        );
        expect(t.takeException(), isNull, reason: locale.name);
      }
    },
  );
  testWidgets('all 28 localized load errors wrap without truncation', (
    t,
  ) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.resetPhysicalSize);
    addTearDown(t.view.resetDevicePixelRatio);
    addTearDown(() async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(milliseconds: 2));
    });
    for (final locale in AppLocale.values) {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(milliseconds: 2));
      final a = (await t.runAsync(() => locale.build()))!.AboutScreen;
      await t.pumpWidget(
        DefaultAssetBundle(
          bundle: _MissingBundle(),
          child: MaterialApp(
            builder: (context, child) => Directionality(
              textDirection: directionFor(locale),
              child: MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(2)),
                child: child!,
              ),
            ),
            home: notices(
              a.thirdPartyNotices,
              a.thirdPartyNoticesScope,
              a.flutterLicenseRegistry,
              a.zashboardAttribution,
              a.noticeLoadError,
            ),
          ),
        ),
      );
      await t.scrollUntilVisible(
        find.text(a.zashboardAttribution),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pumpAndSettle();
      await t.tap(find.text(a.zashboardAttribution));
      await t.pumpAndSettle();
      final error = t.renderObject<RenderParagraph>(
        find
            .descendant(
              of: find.text(a.noticeLoadError),
              matching: find.byType(RichText),
            )
            .first,
      );
      expect(error.didExceedMaxLines, isFalse, reason: locale.name);
      expect(
        error.getBoxesForSelection(
          TextSelection(
            baseOffset:
                a.noticeLoadError.length -
                a.noticeLoadError.characters.last.length,
            extentOffset: a.noticeLoadError.length,
          ),
        ),
        isNotEmpty,
        reason: locale.name,
      );
      expect(t.takeException(), isNull, reason: locale.name);
    }
  });

  testWidgets(
    'tab reaches Back and selectable text; keyboard can select characters',
    (t) async {
      addTearDown(() async {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
      });
      await t.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => notices(
                      'Partial',
                      'Scope',
                      'Registry',
                      'Zashboard',
                      'Error',
                    ),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('Open'));
      await t.pumpAndSettle();
      await t.tap(find.text('Zashboard'));
      await t.pumpAndSettle();
      final editable = find.byType(EditableText);
      expect(editable, findsOneWidget);
      // Traverse without pointer interaction until the actual editor has focus.
      for (
        var i = 0;
        i < 8 && !t.widget<EditableText>(editable).focusNode.hasFocus;
        i++
      ) {
        await key(t, LogicalKeyboardKey.tab);
      }
      final editor = t.widget<EditableText>(editable);
      expect(editor.focusNode.hasFocus, isTrue);
      editor.controller.selection = const TextSelection.collapsed(offset: 0);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.pump(const Duration(milliseconds: 100));
      expect(editor.controller.selection.isCollapsed, isFalse);
      // A Back button can also be reached by keyboard traversal and activated.
      for (
        var i = 0;
        i < 8 &&
            !(FocusManager.instance.primaryFocus?.debugLabel == 'notice back');
        i++
      ) {
        await key(t, LogicalKeyboardKey.tab);
      }
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'notice back');
      await key(t, LogicalKeyboardKey.enter);
      expect(find.text('Registry'), findsOneWidget);
    },
  );

  testWidgets(
    'open routes update labels on locale change and survive pause/resume',
    (t) async {
      addTearDown(() async {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
        await LocaleSettings.setLocale(AppLocale.en);
      });
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.en));
      await t.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const ThirdPartyNoticesScreen.localized(),
                    ),
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('Open'));
      await t.pumpAndSettle();
      final en = (await t.runAsync(() => AppLocale.en.build()))!.AboutScreen;
      final ru = (await t.runAsync(() => AppLocale.ru.build()))!.AboutScreen;
      expect(find.text(en.thirdPartyNotices), findsOneWidget);
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.ru));
      await t.pumpAndSettle();
      expect(find.text(ru.thirdPartyNotices), findsOneWidget);
      expect(find.text(ru.thirdPartyNoticesScope), findsOneWidget);
      final bn = (await t.runAsync(() => AppLocale.bn.build()))!.AboutScreen;
      final ur = (await t.runAsync(() => AppLocale.ur.build()))!.AboutScreen;
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.bn));
      await t.pumpAndSettle();
      expect(find.text(bn.thirdPartyNotices), findsOneWidget);
      expect(find.text(bn.thirdPartyNoticesScope), findsOneWidget);
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.ur));
      await t.pumpAndSettle();
      expect(find.text(ur.thirdPartyNotices), findsOneWidget);
      expect(find.text(ur.thirdPartyNoticesScope), findsOneWidget);
      for (final locale in AppLocale.values) {
        final current = (await t.runAsync(() => locale.build()))!.AboutScreen;
        await t.runAsync(() => LocaleSettings.setLocale(locale));
        await t.pumpAndSettle();
        expect(
          find.text(current.thirdPartyNotices),
          findsOneWidget,
          reason: 'inherited title ${locale.name}',
        );
        expect(
          find.text(current.thirdPartyNoticesScope),
          findsOneWidget,
          reason: 'inherited scope ${locale.name}',
        );
      }
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.ru));
      await t.pumpAndSettle();
      await t.tap(find.text(ru.zashboardAttribution));
      await t.pumpAndSettle();
      expect(find.text(ru.zashboardAttribution), findsOneWidget);
      await t.runAsync(() => LocaleSettings.setLocale(AppLocale.en));
      await t.pumpAndSettle();
      expect(find.text(en.zashboardAttribution), findsOneWidget);
      expect(find.textContaining('Solar System Scope'), findsOneWidget);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await t.pumpAndSettle();
      expect(find.text(en.zashboardAttribution), findsOneWidget);
      await t.tap(find.byTooltip('Back'));
      await t.pumpAndSettle();
      expect(find.text(en.thirdPartyNotices), findsOneWidget);
    },
  );

  testWidgets(
    'Material localizations provide RTL for Arabic, Persian and Urdu',
    (t) async {
      addTearDown(() async {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(milliseconds: 2));
        await LocaleSettings.setLocale(AppLocale.en);
      });
      for (final locale in [
        AppLocale.ar,
        AppLocale.fa,
        AppLocale.ur,
        AppLocale.bn,
      ]) {
        final title = (await t.runAsync(() => locale.build()))!
            .AboutScreen
            .thirdPartyNotices;
        await t.runAsync(() => LocaleSettings.setLocale(locale));
        await t.pumpWidget(
          TranslationProvider(
            child: MaterialApp(
              locale: locale.flutterLocale,
              supportedLocales: AppLocaleUtils.supportedLocales,
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              home: const ThirdPartyNoticesScreen.localized(),
            ),
          ),
        );
        await t.pumpAndSettle();
        expect(find.text(title), findsOneWidget, reason: locale.name);
        expect(
          Directionality.of(t.element(find.text(title))),
          directionFor(locale),
          reason: locale.name,
        );
        expect(t.takeException(), isNull, reason: locale.name);
      }
    },
  );
}
