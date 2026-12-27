import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  for (final firstIsAuto in [true, false]) {
    test('ON waits for success with auto first=$firstIsAuto', () async {
      final queue = LauncherVpnStart();
      final ready = Completer<bool>();
      final started = Completer<void>();
      int starts = 0;
      int backgrounds = 0;
      Future<bool> connect() {
        starts++;
        started.complete();
        return ready.future;
      }

      Future<bool> on() => queue.explicit(
        LauncherVpnAction.connect,
        (_) => connect(),
        onSuccess: (_) async {
          backgrounds++;
        },
      );
      final first = firstIsAuto
          ? queue.autoConnect(
              (_) async => await connect()
                  ? AutomaticStartResult.succeeded
                  : AutomaticStartResult.failed,
            )
          : on();
      await started.future;
      final second = firstIsAuto
          ? on()
          : queue.autoConnect(
              (_) async => await connect()
                  ? AutomaticStartResult.succeeded
                  : AutomaticStartResult.failed,
            );
      expect(backgrounds, 0);
      ready.complete(true);
      expect(await first, isTrue);
      expect(await second, firstIsAuto);
      expect(starts, 1);
      expect(backgrounds, 1);
    });
  }

  for (final firstIsAuto in [true, false]) {
    test('OFF is queued during start; auto first=$firstIsAuto', () async {
      final queue = LauncherVpnStart();
      final gate = Completer<bool>();
      final events = <String>[];
      final entered = Completer<void>();
      Future<bool> start() async {
        events.add('start');
        entered.complete();
        return gate.future;
      }

      final first = firstIsAuto
          ? queue.autoConnect(
              (_) async => await start()
                  ? AutomaticStartResult.succeeded
                  : AutomaticStartResult.failed,
            )
          : queue.explicit(
              LauncherVpnAction.connect,
              (_) => start(),
              onSuccess: (_) async {
                events.add('ON background');
              },
            );
      await entered.future;
      final off = queue.explicit(
        LauncherVpnAction.disconnect,
        (_) async {
          events.add('stop');
          return true;
        },
        onSuccess: (_) async {
          events.add('OFF background');
        },
      );
      await Future<void>.delayed(Duration.zero);
      expect(events, ['start']);
      gate.complete(true);
      expect(await first, isFalse);
      expect(await off, isTrue);
      expect(events, ['start', 'stop', 'OFF background']);
    });
  }

  test('cold OFF suppresses launch auto-connect', () async {
    final queue = LauncherVpnStart();
    final off = queue.explicit(
      LauncherVpnAction.disconnect,
      (_) async => true,
      onSuccess: (_) async {},
    );
    expect(
      await queue.autoConnect((_) async => fail('unexpected auto start')),
      isFalse,
    );
    expect(await off, isTrue);
  });

  test('OFF revokes an earlier queued ON but allows subsequent ON', () async {
    final queue = LauncherVpnStart();
    final operations = <LauncherVpnAction>[];
    final backgrounds = <LauncherVpnAction>[];
    Future<bool> explicit(LauncherVpnAction action) => queue.explicit(
      action,
      (_) async {
        operations.add(action);
        return true;
      },
      onSuccess: (_) async {
        backgrounds.add(action);
      },
    );
    final commands = [
      LauncherVpnAction.connect,
      LauncherVpnAction.disconnect,
      LauncherVpnAction.connect,
      LauncherVpnAction.reconnect,
    ];
    await Future.wait(commands.map(explicit));
    expect(operations, commands.skip(1).toList());
    expect(backgrounds, [LauncherVpnAction.reconnect]);
  });

  test('failed auto-connect is shared without backgrounding ON', () async {
    final queue = LauncherVpnStart();
    final ready = Completer<bool>();
    final launch = queue.autoConnect(
      (_) async => await ready.future
          ? AutomaticStartResult.succeeded
          : AutomaticStartResult.failed,
    );
    final on = queue.explicit(
      LauncherVpnAction.connect,
      (_) async => false,
      onSuccess: (_) async => fail('must not background'),
    );
    ready.complete(false);
    expect(await launch, isFalse);
    expect(await on, isFalse);
  });

  test(
    'a thrown error from an active ON does not prevent processing OFF',
    () async {
      final queue = LauncherVpnStart();
      final entered = Completer<void>();
      final failure = Completer<bool>();
      final failed = queue.explicit(LauncherVpnAction.connect, (_) {
        entered.complete();
        return failure.future;
      }, onSuccess: (_) async => fail('must not background'));
      final checked = expectLater(failed, throwsStateError);
      await entered.future;
      final off = queue.explicit(
        LauncherVpnAction.disconnect,
        (_) async => true,
        onSuccess: (_) async {},
      );
      failure.completeError(StateError('start failure'));
      await checked;
      expect(await off, isTrue);
    },
  );

  test('newer intent invalidates a delayed background action', () async {
    final queue = LauncherVpnStart();
    final entered = Completer<void>();
    final delay = Completer<void>();
    final on = queue.explicit(
      LauncherVpnAction.connect,
      (_) async => true,
      onSuccess: (isCurrent) async {
        entered.complete();
        await delay.future;
        expect(isCurrent(), isFalse);
      },
    );
    await entered.future;
    // Duplicate after completion is a new intent, not an old pending result.
    final off = queue.explicit(
      LauncherVpnAction.disconnect,
      (_) async => true,
      onSuccess: (_) async {},
    );
    expect(await off, isTrue);
    delay.complete();
    expect(await on, isTrue);
  });

  test('ON waits for an external stop before starting', () async {
    var state = LauncherVpnState.stopping;
    var starts = 0;
    final transition = LauncherVpnTransition(
      readState: () async => state,
      wait: () async {
        state = LauncherVpnState.down;
      },
      isActive: () => true,
    );
    expect(
      await transition.connect(() async {
        starts++;
        state = LauncherVpnState.up;
        return true;
      }),
      isTrue,
    );
    expect(starts, 1);
  });

  test(
    'OFF during connecting issues stop and waits for disconnected',
    () async {
      var state = LauncherVpnState.starting;
      final events = <String>[];
      final transition = LauncherVpnTransition(
        readState: () async => state,
        wait: () async {
          events.add('wait');
          state = LauncherVpnState.down;
        },
        isActive: () => true,
      );
      expect(
        await transition.disconnect(() async {
          events.add('stop');
          state = LauncherVpnState.stopping;
        }),
        isTrue,
      );
      expect(events, ['stop', 'wait']);
    },
  );

  test(
    'OFF already stopping does not report success if state never changes',
    () async {
      var waits = 0;
      final transition = LauncherVpnTransition(
        readState: () async => LauncherVpnState.stopping,
        wait: () async {
          waits++;
        },
        isActive: () => true,
        maxWaits: 2,
      );
      expect(
        await transition.disconnect(() async => fail('duplicate stop')),
        isFalse,
      );
      expect(waits, 2);
    },
  );

  test('disposed screen does not start even if stop settled', () async {
    var alive = true;
    final transition = LauncherVpnTransition(
      readState: () async {
        alive = false;
        return LauncherVpnState.down;
      },
      wait: () async => fail('must not wait'),
      isActive: () => alive,
    );
    expect(
      await transition.connect(() async => fail('must not start')),
      isFalse,
    );
  });

  for (final state in [
    LauncherVpnState.stopping,
    LauncherVpnState.starting,
    LauncherVpnState.up,
  ]) {
    test('auto-connect does not restart a service in $state', () async {
      var starts = 0;
      var waits = 0;
      final transition = LauncherVpnTransition(
        readState: () async => state,
        wait: () async {
          waits++;
        },
        isActive: () => true,
      );
      expect(
        await transition.connectAutomatically(() async {
          starts++;
          return true;
        }),
        AutomaticStartResult.skipped,
      );
      expect(starts, 0);
      expect(waits, 0);
    });
  }

  test('auto-connect confirms its start', () async {
    var starts = 0;
    var state = LauncherVpnState.down;
    final transition = LauncherVpnTransition(
      readState: () async => state,
      wait: () async => fail('auto-connect must not wait'),
      isActive: () => true,
    );
    expect(
      await transition.connectAutomatically(() async {
        starts++;
        state = LauncherVpnState.up;
        return true;
      }),
      AutomaticStartResult.succeeded,
    );
    expect(starts, 1);
  });

  test('explicit ON retries when overlapping auto-connect skips', () async {
    final queue = LauncherVpnStart();
    final gate = Completer<bool>();
    var explicitStarts = 0;
    var backgrounds = 0;
    final auto = queue.autoConnect((_) async {
      await gate.future;
      return AutomaticStartResult.skipped;
    });
    final on = queue.explicit(
      LauncherVpnAction.connect,
      (_) async {
        explicitStarts++;
        return true;
      },
      onSuccess: (_) async {
        backgrounds++;
      },
    );
    gate.complete(false);
    expect(await auto, isFalse);
    expect(await on, isTrue);
    expect(explicitStarts, 1);
    expect(backgrounds, 1);
  });

  test('explicit ON does not repeat a failed automatic start', () async {
    final queue = LauncherVpnStart();
    final gate = Completer<AutomaticStartResult>();
    var explicitStarts = 0;
    final auto = queue.autoConnect((_) => gate.future);
    final on = queue.explicit(LauncherVpnAction.connect, (_) async {
      explicitStarts++;
      return true;
    }, onSuccess: (_) async => fail('failure must not background'));
    gate.complete(AutomaticStartResult.failed);
    expect(await auto, isFalse);
    expect(await on, isFalse);
    expect(explicitStarts, 0);
  });

  test(
    'auto exception is shared and does not execute an overlapping ON',
    () async {
      final queue = LauncherVpnStart();
      final gate = Completer<AutomaticStartResult>();
      final auto = queue.autoConnect((_) => gate.future);
      final on = queue.explicit(
        LauncherVpnAction.connect,
        (_) async => fail('must not retry after exception'),
        onSuccess: (_) async => fail('must not background on failure'),
      );
      final checkAuto = expectLater(auto, throwsStateError);
      final checkOn = expectLater(on, throwsStateError);
      gate.completeError(StateError('automatic start failed'));
      await Future.wait([checkAuto, checkOn]);
    },
  );

  test(
    'documents limitation: queue preserves callback delivery order',
    () async {
      final queue = LauncherVpnStart();
      final delivered = <LauncherVpnAction>[];
      Future<bool> command(LauncherVpnAction action) =>
          queue.explicit(action, (_) async {
            delivered.add(action);
            return true;
          }, onSuccess: (_) async {});
      // If a warm OFF is delivered before a stale cold ON, this queue has no
      // metadata to reconstruct the original order of user actions.
      await Future.wait([
        command(LauncherVpnAction.disconnect),
        command(LauncherVpnAction.connect),
      ]);
      expect(delivered, [
        LauncherVpnAction.disconnect,
        LauncherVpnAction.connect,
      ]);
    },
  );
}
