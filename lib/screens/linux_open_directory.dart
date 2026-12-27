import 'dart:io';

/// Opens the About screen's file directory without invoking the Linux plugin.
class LinuxOpenDirectory {
  LinuxOpenDirectory({
    this.executable = 'xdg-open',
    this.debounce = const Duration(milliseconds: 500),
  });

  final String executable;
  final Duration debounce;
  final Stopwatch _sinceLaunch = Stopwatch();
  bool _launching = false;

  Future<void> open(Future<String> Function() getDirectory) async {
    if (_launching ||
        (_sinceLaunch.isRunning && _sinceLaunch.elapsed < debounce)) {
      return;
    }
    _launching = true;
    try {
      final path = await getDirectory();
      if (path.isEmpty) {
        throw ArgumentError.value(path, 'path', 'Directory must not be empty');
      }
      // An absolute path cannot be mistaken for an xdg-open option.
      final directory = Directory(path).absolute.path;
      // Do not hold a pipe or the application open for the file manager.
      await Process.start(
        executable,
        [directory],
        mode: ProcessStartMode.detached,
        runInShell: false,
      );
      _sinceLaunch
        ..reset()
        ..start();
    } finally {
      _launching = false;
    }
  }
}
