import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

class StorageLocalSource {
  final SharedPreferences prefs;
  StorageLocalSource._(this.prefs);
  static late final StorageLocalSource instance;
  static Future<void> init() async{
    final prefs = await SharedPreferences.getInstance();
    instance=StorageLocalSource._(prefs);
  }
  static SharedPreferences get prefsSync => instance.prefs;
//local management
  static const _onboardingKey ='ONBOARDING_COMPLETED';
  static const themeModeKey = 'THEME_MODE';
  static const activeLocaleKey = 'ACTIVE_LOCALE';

  Future<void> saveLocaleCode(String code) async {
    await prefsSync.setString(activeLocaleKey, code);
  }

  Future<String?> getSavedLocaleCode() async {
    return prefsSync.getString(activeLocaleKey);
  }



  Future<void> setActiveLocale(Locale locale) async =>
      prefsSync.setString(activeLocaleKey, locale.languageCode);





  // onboarding
bool get isOnboardingCompleted =>prefs.getBool(_onboardingKey)?? false;
  Future<void>setOnboardingCompleted() async =>
      prefsSync.setBool(_onboardingKey, true);

//theme
bool getThemeIsDark() {
  return prefsSync.getBool(themeModeKey) ?? false;
}

Future<void> saveThemeIsDark(bool isDark) async {
  await prefsSync.setBool(themeModeKey, isDark);
}
}