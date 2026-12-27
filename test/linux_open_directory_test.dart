import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/linux_open_directory_check.dart' as check;

void main() {
  test(
    'Linux directory opener handles process lifecycle and failures',
    check.main,
    skip:
        !Platform.isLinux ||
        !File('/usr/bin/python3').existsSync() ||
        !File('/bin/chmod').existsSync(),
  );
}
