// Run with: dart tool/linux_open_directory_check.dart
// This is a standalone dart:io test, not a Flutter widget test.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../lib/screens/linux_open_directory.dart';

void check(bool value, String message) {
  if (!value) throw StateError(message);
}

Future<void> waitFor(bool Function() condition) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) throw StateError('Timed out');
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

Future<Object> expectFailure(
  Future<void> Function() operation,
  String label,
) async {
  try {
    await operation();
  } catch (error) {
    return error;
  }
  throw StateError('$label must fail');
}

Future<void> main() async {
  final temp = await Directory.systemTemp.createTemp('karing2253_test_');
  final gate = File('${temp.path}/gate');
  final finished = File('${temp.path}/finished');
  var holdLaunches = 0;
  Timer? timer;
  try {
    final fake = File('${temp.path}/fake-opener');
    final calls = File('${temp.path}/calls');
    final mode = File('${temp.path}/mode');
    final injection = File('${temp.path}/injected');
    await fake.writeAsString('''#!/usr/bin/python3
import json, os, sys, time
root = ${jsonEncode(temp.path)}
mode = open(os.path.join(root, 'mode')).read()
with open(os.path.join(root, 'calls'), 'a') as f:
    f.write(json.dumps(sys.argv[1:]) + '\\n')
    f.flush()
if mode == 'hold':
    os.write(1, b'o' * 262144)
    os.write(2, b'e' * 262144)
    deadline = time.monotonic() + 5
    while not os.path.exists(os.path.join(root, 'gate')) and time.monotonic() < deadline:
        time.sleep(0.01)
    with open(os.path.join(root, 'finished'), 'a') as f:
        f.write('done\\n')
elif mode == 'fail':
    with open(os.path.join(root, 'failed-exit'), 'w') as f:
        f.write('exit 19')
    sys.exit(19)
elif mode == 'inherit':
    if os.fork() == 0:
        time.sleep(0.25)
        result = []
        for fd in (1, 2):
            try:
                os.write(fd, b'after parent exit\\n')
                result.append('ok')
            except OSError as error:
                result.append('errno=' + str(error.errno))
        with open(os.path.join(root, 'inherited-result'), 'w') as f:
            f.write(' '.join(result))
        os._exit(0)
''');
    final chmod = await Process.run('/bin/chmod', ['700', fake.path]);
    check(chmod.exitCode == 0, 'chmod failed');

    final opener = LinuxOpenDirectory(
      executable: fake.path,
      debounce: const Duration(milliseconds: 350),
    );
    final unusualPath =
        '${temp.path}/dir with spaces;\$(touch ${injection.path}) & [x]';
    await mode.writeAsString('hold');
    var resolves = 0;
    var ticks = 0;
    timer = Timer.periodic(const Duration(milliseconds: 10), (_) => ticks++);
    final delayedPath = Completer<String>();
    final initial = opener.open(() {
      resolves++;
      return delayedPath.future;
    });
    await opener.open(() async {
      resolves++;
      return 'must not run';
    });
    check(resolves == 1, 'click during path lookup was not suppressed');
    delayedPath.complete(unusualPath);
    await initial.timeout(const Duration(seconds: 2));
    holdLaunches++;
    await opener.open(() async {
      resolves++;
      return 'must not run';
    });
    check(resolves == 1, 'rapid repeat was not suppressed');
    await waitFor(() => calls.existsSync());
    await Future<void>.delayed(const Duration(milliseconds: 500));
    check(ticks >= 5, 'event loop stopped while opener was running');
    await opener.open(() async {
      resolves++;
      return unusualPath;
    });
    holdLaunches++;
    await waitFor(() => calls.readAsLinesSync().length == 2);
    check(resolves == 2, 'long-running opener prevented later retry');
    await gate.writeAsString('go');
    await waitFor(
      () => finished.existsSync() && finished.readAsLinesSync().length == 2,
    );
    timer.cancel();
    timer = null;
    final first =
        jsonDecode((await calls.readAsLines()).first) as List<dynamic>;
    check(
      first.length == 1 && first.single == unusualPath,
      'argument boundary changed',
    );
    check(!await injection.exists(), 'shell injection occurred');
    print(
      'PASS heartbeat, rapid click suppression, retry while child is alive, literal argument/no shell',
    );

    final bad = LinuxOpenDirectory(
      executable: fake.path,
      debounce: Duration.zero,
    );
    final pathError = await expectFailure(
      () => bad.open(() async => throw StateError('path error')),
      'path error',
    );
    check(pathError is StateError, 'path error type');
    final emptyError = await expectFailure(
      () => bad.open(() async => ''),
      'empty path',
    );
    check(emptyError is ArgumentError, 'empty path error type');
    await mode.writeAsString('ok');
    await bad.open(() async => unusualPath);
    await waitFor(() => calls.readAsLinesSync().length == 3);
    print('PASS path resolution/empty-path failures and retry');

    final missing = File('${temp.path}/missing-opener');
    final missingOpener = LinuxOpenDirectory(
      executable: missing.path,
      debounce: Duration.zero,
    );
    final launchError = await expectFailure(
      () => missingOpener.open(() async => unusualPath),
      'missing executable',
    );
    check(launchError is ProcessException, 'missing command error type');
    await fake.copy(missing.path);
    final chmodCopy = await Process.run('/bin/chmod', ['700', missing.path]);
    check(chmodCopy.exitCode == 0, 'chmod copy failed');
    await missingOpener.open(() async => unusualPath);
    await waitFor(() => calls.readAsLinesSync().length == 4);
    print('PASS missing command and retry after executable appears');

    await mode.writeAsString('inherit');
    await bad.open(() async => unusualPath);
    final inherited = File('${temp.path}/inherited-result');
    await waitFor(
      () => inherited.existsSync() && inherited.readAsStringSync().isNotEmpty,
    );
    check(
      await inherited.readAsString() == 'ok ok',
      'descendant cannot write to inherited stdout/stderr',
    );
    print('PASS descendant can write stdout/stderr after opener exits');

    await mode.writeAsString('fail');
    await bad.open(() async => unusualPath);
    await waitFor(() => calls.readAsLinesSync().length == 6);
    await waitFor(() => File('${temp.path}/failed-exit').existsSync());
    print(
      'PASS detached child launch returns without a process exit status (documented limitation)',
    );

    await mode.writeAsString('ok');
    await bad.open(() async => '-relative option-like path');
    await waitFor(() => calls.readAsLinesSync().length == 7);
    final last = jsonDecode((await calls.readAsLines()).last) as List<dynamic>;
    check(
      last.length == 1 &&
          last.single == Directory('-relative option-like path').absolute.path,
      'relative option-like path not made absolute',
    );
    print('PASS option-like path is passed as a single absolute argument');
    print('ALL STANDALONE TESTS PASSED');
  } finally {
    timer?.cancel();
    await gate.writeAsString('go');
    var safeToRemove = holdLaunches == 0;
    if (!safeToRemove) {
      try {
        await waitFor(
          () =>
              finished.existsSync() &&
              finished.readAsLinesSync().length >= holdLaunches,
        );
        safeToRemove = true;
      } on StateError {
        // Preserve the fixture directory if a child has not finished using it.
        print('Temporary test fixture retained: ${temp.path}');
      }
    }
    if (safeToRemove) await temp.delete(recursive: true);
  }
}
