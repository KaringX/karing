import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  for (final phase in ['native start', 'non-cooperative preparation']) {
    test('OFF remains pending during $phase; no parallel stop', () async {
      final queue = LauncherVpnStart();
      final entered = Completer<void>();
      final pending = Completer<void>();
      final events = <String>[];
      final auto = queue.autoConnect((guard) async {
        events.add(phase);
        entered.complete();
        await pending.future;
        events.add('settled');
        return AutomaticStartResult.succeeded;
      });
      await entered.future;
      var offCompleted = false;
      final off = queue
          .explicit(LauncherVpnAction.disconnect, (_) async {
            events.add('stop');
            return true;
          }, onSuccess: (_) async {})
          .then((result) {
            offCompleted = true;
            return result;
          });
      await Future<void>.delayed(Duration.zero);
      expect(events, [phase]);
      expect(offCompleted, isFalse);
      pending.complete();
      expect(await auto, isFalse);
      expect(await off, isTrue);
      expect(events, [phase, 'settled', 'stop']);
    });
  }

  for (final observed in [LauncherVpnState.up, LauncherVpnState.starting]) {
    test('OFF requests one stop after unknown → $observed', () async {
      var state = LauncherVpnState.unknown;
      var stops = 0;
      final transition = LauncherVpnTransition(
        readState: () async => state,
        wait: () async {
          if (state == LauncherVpnState.unknown) state = observed;
        },
        isActive: () => true,
        maxWaits: 2,
      );
      final result = await transition.disconnect(() async {
        stops++;
        state = LauncherVpnState.down;
      });
      expect(stops, 1);
      expect(result, isTrue);
    });
  }

  for (final observed in [LauncherVpnState.down, LauncherVpnState.stopping]) {
    test('OFF does not duplicate stop after unknown → $observed', () async {
      var state = LauncherVpnState.unknown;
      final transition = LauncherVpnTransition(
        readState: () async => state,
        wait: () async {
          state = state == LauncherVpnState.unknown
              ? observed
              : LauncherVpnState.down;
        },
        isActive: () => true,
        maxWaits: 2,
      );
      expect(
        await transition.disconnect(() async => fail('unexpected stop')),
        isTrue,
      );
    });
  }
}
