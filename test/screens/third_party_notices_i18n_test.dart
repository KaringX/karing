import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';

const keys = <String>[
  'thirdPartyNotices',
  'thirdPartyNoticesScope',
  'flutterLicenseRegistry',
  'zashboardAttribution',
  'noticeLoadError',
];

Set<String> flatten(Map<String, dynamic> map, [String prefix = '']) => {
  for (final entry in map.entries)
    if (entry.value is Map<String, dynamic>)
      ...flatten(entry.value as Map<String, dynamic>, '$prefix${entry.key}.')
    else
      '$prefix${entry.key}',
};

Map<String, dynamic> readLocale(String tag) {
  final contents = File('lib/i18n/$tag.i18n.json').readAsStringSync();
  return jsonDecode(contents.replaceFirst('\uFEFF', ''))
      as Map<String, dynamic>;
}

List<String> values(Translations t) => [
  t.AboutScreen.thirdPartyNotices,
  t.AboutScreen.thirdPartyNoticesScope,
  t.AboutScreen.flutterLicenseRegistry,
  t.AboutScreen.zashboardAttribution,
  t.AboutScreen.noticeLoadError,
];

void main() {
  test(
    'actual JSON key parity and generated values, no English fallback',
    () async {
      final files = Directory('lib/i18n')
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.i18n.json'))
          .map((f) => f.uri.pathSegments.last.replaceFirst('.i18n.json', ''))
          .toSet();
      final tags = AppLocale.values
          .map(
            (l) => [
              l.languageCode,
              if (l.countryCode != null) l.countryCode,
            ].join('-'),
          )
          .toSet();
      expect(tags.length, 28);
      expect(tags, containsAll(['bn', 'ur', 'ar', 'fa', 'pa']));
      expect(files, tags);
      final english = readLocale('en');
      final englishKeys = flatten(english);
      final enValues = values(await AppLocale.en.build());
      final placeholder = RegExp(
        r'\$\{[^}]+\}|\$[A-Za-z_]\w*|\{[A-Za-z_]\w*\}',
      );
      for (final locale in AppLocale.values) {
        final tag = [
          locale.languageCode,
          if (locale.countryCode != null) locale.countryCode,
        ].join('-');
        final json = readLocale(tag);
        expect(flatten(json), englishKeys, reason: '$tag key parity');
        final section = json['AboutScreen'] as Map<String, dynamic>;
        final translated = values(await locale.build());
        for (var i = 0; i < keys.length; i++) {
          final raw = section[keys[i]];
          expect(raw, isA<String>(), reason: '$tag ${keys[i]} missing');
          expect((raw as String).trim(), isNotEmpty, reason: '$tag ${keys[i]}');
          expect(translated[i], raw, reason: '$tag generated ${keys[i]}');
          expect(
            placeholder.allMatches(raw).map((m) => m.group(0)).toList(),
            placeholder.allMatches(enValues[i]).map((m) => m.group(0)).toList(),
            reason: '$tag placeholders ${keys[i]}',
          );
          if (locale != AppLocale.en) {
            expect(
              raw,
              isNot(enValues[i]),
              reason: '$tag English fallback ${keys[i]}',
            );
          }
        }
      }
    },
  );
}
