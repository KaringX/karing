import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/third_party_notices_screen.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/routes.dart';
import 'package:material_ui/material_ui.dart';

class _MissingBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async => throw FlutterError('missing');
}

Widget _app({AssetBundle? bundle}) {
  const screen = ThirdPartyNoticesScreen(
    title: 'Partial notices',
    scope: 'Incomplete: not all native and core notices are covered.',
    registryLabel: 'Flutter registry',
    zashboardLabel: 'Zashboard attribution',
    loadError: 'Notice unavailable',
  );
  final app = MaterialApp(home: screen);
  return bundle == null ? app : DefaultAssetBundle(bundle: bundle, child: app);
}

class _TrackedAbout extends LasyRenderingStatefulWidget {
  const _TrackedAbout();
  @override
  State<_TrackedAbout> createState() => _TrackedAboutState();
}

class _TrackedAboutState extends LasyRenderingState<_TrackedAbout> {
  @override
  Widget build(BuildContext context) => Scaffold(
    body: ThirdPartyNoticesEntry(
      label: 'Partial entry',
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const ThirdPartyNoticesScreen(
            title: 'Partial',
            scope: 'Scope',
            registryLabel: 'Registry',
            zashboardLabel: 'Zashboard',
            loadError: 'error',
          ),
        ),
      ),
    ),
  );
}

void main() {
  setUp(() => rootBundle.clear());

  testWidgets('shows the bundled Zashboard attribution offline and returns', (
    tester,
  ) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    await tester.pumpWidget(_app());
    expect(find.textContaining('Incomplete:'), findsOneWidget);
    await tester.tap(find.text('Zashboard attribution'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Solar System Scope'), findsOneWidget);
    expect(
      find.textContaining('https://www.solarsystemscope.com/textures/'),
      findsOneWidget,
    );
    expect(
      find.textContaining('not bundled with this application'),
      findsOneWidget,
    );
    expect(find.byType(SelectableText), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Flutter registry'), findsOneWidget);
  });

  testWidgets('wraps at larger text sizes on a narrow screen', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: const ThirdPartyNoticesScreen(
          title: 'Partial notices',
          scope: 'Incomplete: not all native and core notices are covered.',
          registryLabel: 'Flutter registry',
          zashboardLabel: 'Zashboard attribution',
          loadError: 'Notice unavailable',
        ),
      ),
    );
    await tester.scrollUntilVisible(
      find.text('Zashboard attribution'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Zashboard attribution'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Solar System Scope'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'shows an error rather than an empty notice if asset is missing',
    (tester) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      await tester.pumpWidget(_app(bundle: _MissingBundle()));
      await tester.tap(find.text('Zashboard attribution'));
      await tester.pumpAndSettle();
      expect(find.text('Notice unavailable'), findsOneWidget);
    },
  );

  testWidgets('opens registered license text and exposes keyboard focus', (
    tester,
  ) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    LicenseRegistry.addLicense(
      () => Stream.value(
        const LicenseEntryWithLineBreaks([
          'example_package',
        ], 'Example license text'),
      ),
    );
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_app());
    expect(
      tester.getSemantics(find.text('Flutter registry')),
      matchesSemantics(
        label: 'Flutter registry',
        hasTapAction: true,
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasFocusAction: true,
        isFocusable: true,
        hasSelectedState: true,
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('example_package'), findsOneWidget);
    await tester.tap(find.text('example_package'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Example license text'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('Android TV D-pad reaches and scrolls attribution, then Back', (
    tester,
  ) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 2));
    });
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await tester.pumpWidget(
      Shortcuts(
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
        },
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: ThirdPartyNoticesEntry(
                label: 'About partial',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ThirdPartyNoticesScreen(
                      title: 'Partial',
                      scope: 'Scope',
                      registryLabel: 'Registry',
                      zashboardLabel: 'Zashboard',
                      loadError: 'error',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('About partial'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.textContaining('Solar System Scope'), findsOneWidget);
    final scroll = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(SingleChildScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(scroll.position.maxScrollExtent, greaterThan(0));
    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(scroll.position.pixels, scroll.position.maxScrollExtent);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(scroll.position.pixels, lessThan(scroll.position.maxScrollExtent));
    // Reach the actual Back button at the top, then activate it using select.
    for (var i = 0; i < 20; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('Registry'), findsOneWidget);
    // Invoke the route's actual Back button, not tester.pageBack's fallback.
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('About partial'), findsOneWidget);
  });

  testWidgets(
    'actual About entry retains the Russian partial marker at 320px and 2x',
    (tester) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      const label = 'Сведения о сторонних компонентах (неполные)';
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Scaffold(
            body: ThirdPartyNoticesEntry(label: label, onTap: () {}),
          ),
        ),
      );
      final paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(of: find.text(label), matching: find.byType(RichText)),
      );
      expect(paragraph.didExceedMaxLines, isFalse);
      expect(
        paragraph.getBoxesForSelection(
          TextSelection(
            baseOffset: label.indexOf('(неполные)'),
            extentOffset: label.length,
          ),
        ),
        isNotEmpty,
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'project lifecycle stack tracks both branches and nested registry',
    (tester) async {
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(milliseconds: 2));
      });
      LicenseRegistry.addLicense(
        () => Stream.value(
          const LicenseEntryWithLineBreaks(['stack_example'], 'stack license'),
        ),
      );
      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [AppRouteObserver.instance],
          home: const _TrackedAbout(),
        ),
      );
      final about = tester.state<_TrackedAboutState>(
        find.byType(_TrackedAbout),
      );
      expect(AppRouteObserver.instance.currentRoute(), about.hashCode);
      await tester.tap(find.text('Partial entry'));
      await tester.pumpAndSettle();
      final notices = tester.state(find.byType(ThirdPartyNoticesScreen));
      expect(AppRouteObserver.instance.currentRoute(), notices.hashCode);
      await tester.tap(find.text('Zashboard'));
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), isNot(notices.hashCode));
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), notices.hashCode);
      await tester.tap(find.text('Registry'));
      await tester.pumpAndSettle();
      final registryStack = AppRouteObserver.instance.currentRoute();
      expect(registryStack, isNot(notices.hashCode));
      await tester.tap(find.text('stack_example'));
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), registryStack);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), registryStack);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), notices.hashCode);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(AppRouteObserver.instance.currentRoute(), about.hashCode);
    },
  );
}
