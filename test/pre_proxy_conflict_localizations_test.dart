import 'package:flutter_test/flutter_test.dart';
import 'package:karing/i18n/strings.g.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('conflict warning has localized text for every supported locale', () async {
    final english = await AppLocale.en.build();
    final englishWarning = english.meta.urlTestCustomGroupSharedNodeConflict;
    final englishHint = english.meta.urlTestCustomGroupSharedNodeHint;
    expect(AppLocale.values, hasLength(28));
    for (final locale in AppLocale.values) {
      final translations = await locale.build();
      final warning = translations.meta.urlTestCustomGroupSharedNodeConflict;
      final hint = translations.meta.urlTestCustomGroupSharedNodeHint;
      expect(warning, isNotEmpty, reason: locale.toString());
      expect(hint, isNotEmpty, reason: locale.toString());
      if (locale != AppLocale.en) {
        expect(warning, isNot(englishWarning), reason: locale.toString());
        expect(hint, isNot(englishHint), reason: locale.toString());
      }
    }
  });
}
