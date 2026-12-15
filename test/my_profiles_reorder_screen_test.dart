import 'dart:ui' show PointerDeviceKind;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/my_profiles_reorder_screen.dart';

void main() {
  late List<ServerConfigGroupItem> originalItems;

  setUp(() {
    originalItems = List.of(ServerManager.getConfig().items);
  });

  tearDown(() {
    ServerManager.getConfig().items = originalItems;
  });

  Future<void> openScreen(
    WidgetTester tester,
    List<String> names,
    void Function(List<String>) onReorder,
  ) async {
    ServerManager.getConfig().items = [
      for (var i = 0; i < names.length; i++)
        ServerConfigGroupItem()
          ..groupid = 'group$i'
          ..remark = names[i],
    ];
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: ThemeData(platform: TargetPlatform.iOS),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => MyProfilesReorderScreen(onReorder: onReorder),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> dragHandle(
    WidgetTester tester,
    String from,
    String to, {
    PointerDeviceKind kind = PointerDeviceKind.mouse,
  }) async {
    final fromRow = find
        .ancestor(of: find.text(from), matching: find.byType(Material))
        .first;
    final handle = find.descendant(
      of: fromRow,
      matching: find.byIcon(Icons.drag_handle),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(handle),
      kind: kind,
    );
    await gesture.moveTo(tester.getCenter(find.text(to)));
    await tester.pumpAndSettle();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('touch can immediately drag the handle', (tester) async {
    List<String>? result;
    await openScreen(tester, ['Alpha', 'Beta', 'Gamma'], (ids) => result = ids);
    await dragHandle(tester, 'Alpha', 'Gamma', kind: PointerDeviceKind.touch);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_outlined));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 2));
    expect(result, ['group1', 'group0', 'group2']);
  });

  testWidgets('desktop handle immediately reorders and reports on exit', (
    tester,
  ) async {
    List<String>? result;
    await openScreen(tester, ['Alpha', 'Beta', 'Gamma'], (ids) => result = ids);
    expect(find.byIcon(Icons.drag_handle), findsNWidgets(3));

    await dragHandle(tester, 'Alpha', 'Gamma');
    expect(
      tester.getTopLeft(find.text('Alpha')).dy,
      greaterThan(tester.getTopLeft(find.text('Beta')).dy),
    );
    expect(result, isNull);
    await dragHandle(tester, 'Gamma', 'Beta');
    expect(
      tester.getTopLeft(find.text('Gamma')).dy,
      lessThan(tester.getTopLeft(find.text('Beta')).dy),
    );
    await tester.tap(find.byIcon(Icons.arrow_back_ios_outlined));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 2));
    expect(result, ['group2', 'group1', 'group0']);
  });

  testWidgets('unchanged order does not report on exit', (tester) async {
    List<String>? result;
    await openScreen(tester, ['Alpha'], (ids) => result = ids);
    expect(find.byIcon(Icons.drag_handle), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_outlined));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 2));
    expect(result, isNull);
  });

  testWidgets('empty list and long names render without overflow', (
    tester,
  ) async {
    await openScreen(tester, [], (_) {});
    expect(find.byIcon(Icons.drag_handle), findsNothing);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_outlined));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 2));
    final name = 'Long name ' * 100;
    await openScreen(tester, [name], (_) {});
    expect(find.byIcon(Icons.drag_handle), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_outlined));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 2));
  });
}
