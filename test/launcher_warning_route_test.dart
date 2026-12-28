import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karing/screens/dismissible_warning_route.dart';

void main() {
  testWidgets('cancellation removes only the launcher warning route', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    final cancel = Completer<void>();
    late BuildContext home;
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        home: Builder(
          builder: (context) {
            home = context;
            return const Text('home');
          },
        ),
      ),
    );
    final warning = showCancellableWarningRoute(
      home,
      const RouteSettings(name: 'warning'),
      (_) => const AlertDialog(title: Text('warning')),
      cancel.future,
    );
    await tester.pumpAndSettle();
    expect(find.text('warning'), findsOneWidget);
    unawaited(
      navigator.currentState!.push<void>(
        MaterialPageRoute(
          builder: (_) => const Scaffold(body: Text('unrelated')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    cancel.complete();
    await tester.pumpAndSettle();
    await warning;
    expect(find.text('unrelated'), findsOneWidget);
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('warning'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });
}
