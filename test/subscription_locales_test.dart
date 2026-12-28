import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';

void main() {
  test(
    'all locale hints and privacy strings match their JSON source',
    () async {
      const keys = [
        'subscriptionHintUnknown',
        'subscriptionHintAccess',
        'subscriptionHintNotFound',
        'subscriptionHintRateLimited',
        'subscriptionHintServer',
        'subscriptionHintNetwork',
        'subscriptionHintContent',
        'subscriptionDetailsHidden',
        'subscriptionShowOriginal',
        'subscriptionRevealWarning',
        'subscriptionCopyOriginal',
      ];
      expect(AppLocale.values.length, 28);
      for (final locale in AppLocale.values) {
        final jsonFile = File('lib/i18n/${locale.languageTag}.i18n.json');
        final source = jsonFile.readAsStringSync().replaceFirst('\uFEFF', '');
        final meta =
            (jsonDecode(source) as Map<String, dynamic>)['meta']
                as Map<String, dynamic>;
        final t = await locale.build();
        final typed = [
          t.meta.subscriptionHintUnknown,
          t.meta.subscriptionHintAccess,
          t.meta.subscriptionHintNotFound,
          t.meta.subscriptionHintRateLimited,
          t.meta.subscriptionHintServer,
          t.meta.subscriptionHintNetwork,
          t.meta.subscriptionHintContent,
          t.meta.subscriptionDetailsHidden,
          t.meta.subscriptionShowOriginal,
          t.meta.subscriptionRevealWarning,
          t.meta.subscriptionCopyOriginal,
        ];
        for (var i = 0; i < keys.length; i++) {
          expect(
            typed[i],
            meta[keys[i]],
            reason: '${locale.languageTag}/${keys[i]}',
          );
          expect(
            t['meta.${keys[i]}'],
            meta[keys[i]],
            reason: '${locale.languageTag}/${keys[i]} flat',
          );
        }
      }
    },
  );
}
