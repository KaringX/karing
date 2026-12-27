import 'dart:async';

import 'package:material_ui/material_ui.dart';

Future<void> showCancellableWarningRoute(
  BuildContext context,
  RouteSettings settings,
  WidgetBuilder builder,
  Future<void> dismissWhen,
) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final route = DialogRoute<void>(
    context: context,
    themes: InheritedTheme.capture(from: context, to: navigator.context),
    barrierDismissible: false,
    barrierColor:
        DialogTheme.of(context).barrierColor ??
        Theme.of(context).dialogTheme.barrierColor ??
        (Theme.of(context).useMaterial3
            ? Theme.of(context).colorScheme.scrim.withValues(alpha: 0.32)
            : Colors.black54),
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
    settings: settings,
    builder: builder,
  );
  final result = navigator.push(route);
  unawaited(
    dismissWhen.then((_) {
      // Only remove this dialog; never pop an unrelated route over it.
      if (navigator.mounted && route.isActive && route.navigator == navigator) {
        navigator.removeRoute(route);
      }
    }),
  );
  await result;
}
