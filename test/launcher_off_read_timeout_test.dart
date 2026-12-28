import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  for (final afterStop in [false, true]) {
    testWidgets(
      'OFF fails honestly when state read stalls afterStop=$afterStop',
      (tester) async {
        final read = Completer<LauncherVpnState>();
        final queue = LauncherVpnStart();
        var stops = 0;
        var reads = 0;
        bool? offResult;
        var backgrounds = 0;
        var nextRan = false;
        final transition = LauncherVpnTransition(
          readState: () {
            reads++;
            return afterStop && reads == 1
                ? Future.value(LauncherVpnState.up)
                : read.future;
          },
          wait: () async => fail('timed-out reads must not be retried'),
          isActive: () => true,
        );
        final off = queue
            .explicit(
              LauncherVpnAction.disconnect,
              (_) async {
                return transition.disconnect(() async {
                  stops++;
                });
              },
              onSuccess: (_) async {
                backgrounds++;
              },
            )
            .then((value) => offResult = value);
        final next = queue.explicit(LauncherVpnAction.connect, (_) async {
          nextRan = true;
          return false;
        }, onSuccess: (_) async => fail('unexpected success'));
        await tester.pump();
        expect(reads, afterStop ? 2 : 1);
        expect(stops, afterStop ? 1 : 0);
        await tester.pump(const Duration(seconds: 3));
        final resultBeforePlatformReturned = offResult;
        final nextBeforePlatformReturned = nextRan;
        expect(read.isCompleted, isFalse);
        read.complete(LauncherVpnState.down);
        await tester.pump();
        await off;
        await next;
        expect(resultBeforePlatformReturned, isFalse);
        expect(nextBeforePlatformReturned, isTrue);
        expect(backgrounds, 0);
      },
    );
  }

  testWidgets('no timeout is applied to a pending stop mutation', (
    tester,
  ) async {
    final stop = Completer<void>();
    final queue = LauncherVpnStart();
    var stopInvoked = false;
    var nextRan = false;
    final transition = LauncherVpnTransition(
      readState: () async =>
          stop.isCompleted ? LauncherVpnState.down : LauncherVpnState.up,
      wait: () async => fail('unexpected poll'),
      isActive: () => true,
    );
    final off = queue.explicit(LauncherVpnAction.disconnect, (_) {
      return transition.disconnect(() {
        stopInvoked = true;
        return stop.future;
      });
    }, onSuccess: (_) async {});
    final next = queue.explicit(LauncherVpnAction.connect, (_) async {
      nextRan = true;
      return false;
    }, onSuccess: (_) async {});
    await tester.pump();
    expect(stopInvoked, isTrue);
    await tester.pump(const Duration(seconds: 30));
    expect(nextRan, isFalse);
    stop.complete();
    await tester.pump();
    expect(await off, isTrue);
    expect(await next, isFalse);
    expect(nextRan, isTrue);
  });
}
