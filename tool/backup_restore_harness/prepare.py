#!/usr/bin/env python3
"""Prepare a standalone regression harness from this checkout's exact methods."""
import argparse
import shutil
import subprocess
from pathlib import Path

here = Path(__file__).resolve().parent
repo = here.parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--out', type=Path, required=True,
                    help='New empty output directory outside the source tree')
parser.add_argument('--baseline-auto', metavar='REF',
                    help='Read the auto-backup action from this Git ref')
parser.add_argument('--baseline-icloud', metavar='REF',
                    help='Read the iCloud restore action from this Git ref')
parser.add_argument('--baseline-dialog', metavar='REF',
                    help='Read the shared dialog from this Git ref')
args = parser.parse_args()
out = args.out.resolve()
if out == repo or repo in out.parents:
    parser.error('Output must be outside the source tree')
out.mkdir(parents=True, exist_ok=False)
(out / 'lib').mkdir()
(out / 'test').mkdir()
for src, dest in [('pubspec.yaml.txt', 'pubspec.yaml'),
                  ('support.dart.txt', 'lib/support.dart'),
                  ('auto_backup_test.dart.txt', 'test/auto_backup_test.dart')]:
    shutil.copyfile(here / 'templates' / src, out / dest)

def read(path, ref=None):
    if ref:
        return subprocess.check_output(['git', 'show', f'{ref}:{path}'],
                                       cwd=repo, text=True)
    return (repo / path).read_text(encoding='utf-8')

def between(source, start, end):
    first = source.index(start)
    return source[first:source.index(end, first)]

group = read('lib/screens/group_helper.dart', args.baseline_dialog)
auto = read('lib/screens/backup_and_sync_auto_backup_screen.dart', args.baseline_auto)
icloud = read('lib/screens/backup_and_sync_icloud_screen.dart', args.baseline_icloud)
manager = read('lib/app/modules/server_manager.dart')
dialog = between(group, '  static Future<ImportConfirmResult> showImportConfirmDialog(',
                 '\n  static Future<ReturnResultError?> restoreBackupFromUrl(')
restore = between(group, '  static Future<void> backupRestoreFromZip(',
                  '\n  static Future<void> syncByScanQRcode(')
tap = between(auto, '  Future<void> onTapDownload(', '\n  Future<void> onTapDelete(')
icloud_tap = between(icloud, '  Future<void> onTapDownload(',
                     '\n  Future<void> onTapDelete(')
first = manager.index('  static Future<ReturnResultError?> reloadFromZip(')
last = manager.index('\n  }\n}', first) + len('\n  }\n')
reload_method = manager[first:last]
text = '''// Generated from the checkout for regression tests; do not edit.
// ignore_for_file: deprecated_member_use, unused_catch_stack
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'support.dart';

class GroupHelper {
''' + dialog + '\n' + restore + '''\n}
class AutoBackupAction {
  AutoBackupAction(this.context);
  final BuildContext context;
  bool get mounted => context.mounted;
''' + tap + '''\n}
class ICloudBackupAction {
  ICloudBackupAction(this.context);
  final BuildContext context;
  bool _restoring = false;
  bool get mounted => context.mounted;
''' + icloud_tap + '''\n}
class ServerManager {
  static final _serverConfig = <String>[];
  static final _diversionGroupConfig = <String>[];
  static final _use = <String>[];
  static final _onEventReloadFromZip = <String, Future<void> Function()>{};
  static Future<void> loadServerConfig() async {}
  static Future<void> loadDiversionGroupConfig() async {}
  static Future<void> loadUse() async {}
  static void setDirty(bool value) { TestEnvironment.reloadCalls++; }
''' + reload_method + '\n}\n'
(out / 'lib/extracted.dart').write_text(text, encoding='utf-8')
print(f'Prepared isolated harness in {out}')
