import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const _keyThemeMode = 'app_theme_mode';
  static const _keyFirstLaunch = 'is_first_launch';

  Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool(_keyFirstLaunch) ?? false;
    if (!seen) {
      await prefs.setBool(_keyFirstLaunch, true);
    }
    return !seen;
  }

  Future<void> clearFirstInstall() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyFirstLaunch);
  }

  Future<String?> getAppThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyThemeMode);
  }

  Future<void> setAppThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyThemeMode, mode);
  }
}
