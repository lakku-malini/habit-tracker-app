import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save string
  static Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  // Get string
  static String? getString(String key) {
    return _prefs?.getString(key);
  }

// Save List<String>
  static Future<void> setStringList(String key, List<String> value) async {
    await _prefs?.setStringList(key, value);
  }

  // Get List<String>
  static List<String>? getStringList(String key) {
    return _prefs?.getStringList(key);
  }
  // Save boolean
  static Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  // Get boolean
  static bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  // Remove key
  static Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  // Clear all keys
  static Future<void> clearAll() async {
    await _prefs?.clear();
  }
}
