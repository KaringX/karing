import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  test(
    'OFF releases a cooperative pending preparation before native start',
    () async {
      final queue = LauncherVpnStart();
      final dialog = Completer<void>();
      final shown = Completer<void>();
      var nativeStarts = 0;
      var stops = 0;
      final auto = queue.autoConnect((guard) async {
        shown.complete();
        await Future.any([dialog.future, guard.cancelled]);
        if (!guard.isCurrent) return AutomaticStartResult.skipped;
        nativeStarts++;
        return AutomaticStartResult.succeeded;
      });
      await shown.future;
      final joinedOn = queue.explicit(LauncherVpnAction.connect, (_) async {
        fail('revoked ON must not retry');
      }, onSuccess: (_) async => fail('revoked ON must not background'));
      final off = queue.explicit(LauncherVpnAction.disconnect, (_) async {
        stops++;
        return true;
      }, onSuccess: (_) async {});
      expect(await auto, isFalse);
      expect(await joinedOn, isFalse);
      expect(await off, isTrue);
      expect(dialog.isCompleted, isFalse);
      dialog.complete();
      await Future<void>.delayed(Duration.zero);
      expect(stops, 1);
      expect(nativeStarts, 0);
    },
  );

  test('unknown state is not confirmed as OFF', () async {
    final transition = LauncherVpnTransition(
      readState: () async => LauncherVpnState.unknown,
      wait: () async {},
      isActive: () => true,
      maxWaits: 0,
    );
    expect(await transition.disconnect(() async {}), isFalse);
  });
}
