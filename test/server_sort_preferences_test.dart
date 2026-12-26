import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/modules/setting_manager.dart';

void main() {
  test('legacy settings keep their existing latency preferences', () {
    final settings = SettingConfigItemUIScreen.fromJsonStatic({
      'sort_server_my_profiles': true,
      'sort_server_select_server': false,
    });
    expect(settings.sortServerMyProfiles, isTrue);
    expect(settings.sortServerSelectServer, isFalse);
    expect(settings.sortServerMyProfilesName, 0);
    expect(settings.sortServerSelectServerName, 0);
  });

  test('name sort preferences round trip independently', () {
    final settings = SettingConfigItemUIScreen()
      ..sortServerMyProfilesName = 1
      ..sortServerSelectServerName = 2;
    final json =
        jsonDecode(jsonEncode(settings.toJson())) as Map<String, dynamic>;
    final restored = SettingConfigItemUIScreen.fromJsonStatic(json);
    expect(restored.sortServerMyProfilesName, 1);
    expect(restored.sortServerSelectServerName, 2);
  });

  test('invalid name sort preferences fall back to the old setting', () {
    for (final invalid in [null, -1, 3, '1', 1.0, true]) {
      final settings = SettingConfigItemUIScreen.fromJsonStatic({
        'sort_server_my_profiles': true,
        'sort_server_my_profiles_name': invalid,
        'sort_server_select_server_name': invalid,
      });
      expect(settings.sortServerMyProfiles, isTrue);
      expect(settings.sortServerMyProfilesName, 0);
      expect(settings.sortServerSelectServerName, 0);
    }
  });
}
