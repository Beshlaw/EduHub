import 'package:edu_hub/core/utils/app_shared_preferences.dart';

class LocaleService {
  static const String localeKey = 'locale';
  static const String defaultLocale = 'en';

  String getSavedLocale() {
    final Object? saved = AppPreferences().getData(localeKey);
    if (saved is String && saved.isNotEmpty) {
      return saved;
    }
    return defaultLocale;
  }

  Future<void> saveLocale(String locale) async {
    await AppPreferences().setData(localeKey, locale);
  }
}
