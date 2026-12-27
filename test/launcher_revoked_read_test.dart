import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  for (final phase in ['before dispatch', 'after acknowledgement']) {
    test('OFF proceeds after revoking a stalled state read $phase', () async {
      final queue = LauncherVpnStart();
      final requested = Completer<void>();
      final read = Completer<LauncherVpnState>();
      var starts = 0;
      var stops = 0;
      Future<LauncherVpnState> readState() {
        if (phase == 'after acknowledgement' && starts == 0) {
          return Future.value(LauncherVpnState.down);
        }
        requested.complete();
        return read.future;
      }

      final on = queue.explicit(LauncherVpnAction.connect, (guard) {
        final transition = LauncherVpnTransition(
          readState: readState,
          wait: () async => fail('not a polling delay'),
          isActive: () => guard!.isCurrent,
          startGuard: guard,
        );
        return transition.connect(() async {
          starts++;
          return true;
        });
      }, onSuccess: (_) async => fail('superseded start must not background'));
      await requested.future;
      final off = queue.explicit(LauncherVpnAction.disconnect, (_) async {
        stops++;
        return true;
      }, onSuccess: (_) async {});
      expect(await off.timeout(const Duration(seconds: 1)), isTrue);
      expect(await on, isFalse);
      expect(read.isCompleted, isFalse);
      // The platform call itself was not cancelled. A late error must not
      // poison the queue or surface as an unhandled exception.
      read.completeError(StateError('late state read failure'));
      await Future<void>.delayed(Duration.zero);
      expect(starts, phase == 'before dispatch' ? 0 : 1);
      expect(stops, 1);
    });
  }
}
