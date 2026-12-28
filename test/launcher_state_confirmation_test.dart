import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';

void main() {
  test('native start acknowledgement alone is not ON success', () async {
    final transition = LauncherVpnTransition(
      readState: () async => LauncherVpnState.down,
      wait: () async {},
      isActive: () => true,
      maxWaits: 2,
    );
    expect(await transition.connect(() async => true), isFalse);
  });

  test('auto accepts a native acknowledgement only after connected', () async {
    const down = LauncherVpnState.down;
    final transition = LauncherVpnTransition(
      readState: () async => down,
      wait: () async {},
      isActive: () => true,
      maxWaits: 2,
    );
    expect(
      await transition.connectAutomatically(() async => true),
      AutomaticStartResult.failed,
    );
  });

  test('ON does not silently retry an existing failed start', () async {
    var state = LauncherVpnState.starting;
    var starts = 0;
    final transition = LauncherVpnTransition(
      readState: () async => state,
      wait: () async => state = LauncherVpnState.down,
      isActive: () => true,
      maxWaits: 2,
    );
    final result = await transition.connect(() async {
      starts++;
      return true;
    });
    expect(result, isFalse);
    expect(starts, 0);
  });
}
