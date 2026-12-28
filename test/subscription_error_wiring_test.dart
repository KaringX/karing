import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

String source(String file) => File('lib/screens/$file').readAsStringSync();

String windowFrom(String source, String start, int length) {
  final index = source.indexOf(start);
  expect(index, isNonNegative, reason: 'Missing source marker: $start');
  final end = index + length;
  return source.substring(index, end < source.length ? end : source.length);
}

void main() {
  const helperImport =
      "import 'package:karing/screens/subscription_error_dialog.dart';";

  test('import failure passes the original error, not a formatted label', () {
    final text = source('add_profile_by_link_or_content_screen.dart');
    expect(text, contains(helperImport));
    final add = windowFrom(text, 'Future<void> onAdd(', 4000);
    expect(
      add,
      contains('DialogUtils.showAlertDialog(context, error.message)'),
    );
    expect(add, contains('tcontext.meta.addSuccess'));
    expect(add, contains('Navigator.pop(context, true)'));
    expect(
      add,
      contains('showSubscriptionErrorDialog(context, result.error!.message)'),
    );
    expect(add, isNot(contains('profileAddFailedThenDownloadAndImport')));
    expect(add, isNot(contains('profileAddFailedHandshakeException')));
    expect(add, isNot(contains('profileAddFailedFormatException')));
    expect(
      add,
      matches(
        RegExp(
          r'if \(!mounted\)\s*\{\s*return;\s*\}\s*'
          r'showSubscriptionErrorDialog\(context, result\.error!\.message\)',
        ),
      ),
    );
  });

  test('file import and home update pass failures to the safe dialog', () {
    final fileImport = source('add_profile_by_import_from_file_screen.dart');
    expect(fileImport, contains(helperImport));
    expect(
      fileImport,
      contains(
        'showSubscriptionErrorDialog(context, error.message, isLocalFile: true)',
      ),
    );
    final home = source('home_screen_widgets.dart');
    expect(home, contains(helperImport));
    final update = windowFrom(
      home,
      'final pendingReload = ServerManager.reload(group.groupid)',
      500,
    );
    expect(update, contains('setState(() {});'));
    expect(update, contains('if (!mounted) return;'));
    expect(
      update,
      contains('showSubscriptionErrorDialog(context, error.message)'),
    );
  });

  for (final file in ['my_profiles_screen.dart', 'server_select_screen.dart']) {
    test('$file passes raw individual-update errors after mounted check', () {
      final text = source(file);
      expect(text, contains(helperImport));
      final update = windowFrom(
        text,
        'ServerManager.reload(item.groupid).then((value)',
        900,
      );
      expect(
        update,
        matches(
          RegExp(
            r'if \(!mounted\)\s*\{\s*return;\s*\}'
            r'[\s\S]*?if \(value != null\)\s*\{\s*'
            r'showSubscriptionErrorDialog\(context, value\.message\)',
          ),
        ),
      );
      expect(update, contains('_buildData();'));
      expect(update, isNot(contains('updateFailed(p:')));
    });

    test('$file routes traffic failures and the 405 reload fallback', () {
      final text = source(file);
      final traffic = windowFrom(
        text,
        'CommonWidget.createGroupTraffic(',
        2400,
      );
      expect(
        traffic,
        matches(
          RegExp(
            r'if \(!mounted\)\s*\{\s*return;\s*\}'
            r'[\s\S]*?if \(value\.error != null\)',
          ),
        ),
      );
      expect(
        traffic,
        matches(
          RegExp(
            r'if \(value\.error!\.message\.contains\("405"\)\)'
            r'[\s\S]*?ServerManager\.reload\(item\.groupid\)'
            r'[\s\S]*?if \(!mounted\)\s*\{\s*return;\s*\}'
            r'[\s\S]*?showSubscriptionErrorDialog\(context, value\.message\)'
            r'[\s\S]*?\} else \{\s*'
            r'DialogUtils\.showAlertDialog\(\s*context,',
          ),
        ),
      );
      expect(
        traffic,
        contains('updateFailed(p: value.error!.message)'),
      ); // Traffic-only failures remain unchanged.
      if (file == 'server_select_screen.dart') {
        expect(traffic, contains('ServerManager.setDirty(true)'));
      }
    });
  }
}
