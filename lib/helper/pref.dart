import 'package:shared_preferences/shared_preferences.dart';

class Pref {
  static SharedPreferences? _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Safe getter that doesn't crash if init failed (returns null/default)
  static SharedPreferences get prefs {
    if (_prefs == null) throw Exception('Pref not initialized');
    return _prefs!;
  }

  static bool get showOnboarding => _prefs?.getBool('showOnboarding') ?? true;

  static set showOnboarding(bool value) =>
      _prefs?.setBool('showOnboarding', value);

  static bool get isDarkMode => _prefs?.getBool('isDarkMode') ?? false;

  static set isDarkMode(bool value) => _prefs?.setBool('isDarkMode', value);

  static String get userName => _prefs?.getString('userName') ?? 'User';

  static set userName(String value) => _prefs?.setString('userName', value);
}
