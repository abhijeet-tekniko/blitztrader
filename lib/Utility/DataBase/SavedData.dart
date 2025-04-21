import 'package:shared_preferences/shared_preferences.dart';

class SavedData {
  static late SharedPreferences _prefs;

  /// Initialize SharedPreferences (Call this in `main()` before using it)
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Save String Data
  static Future<void> saveString({required String key, required String value}) async {
    await _prefs.setString(key, value);
  }

  /// Get String Data
  static String? getString({required String key}) {
    return _prefs.getString(key);
  }

  /// Save Integer Data
  static Future<void> saveInt({required String key, required int value}) async {
    await _prefs.setInt(key, value);
  }

  /// Get Integer Data
  static int? getInt({required String key}) {
    return _prefs.getInt(key);
  }

  /// Save Double Data
  static Future<void> saveDouble({required String key, required double value}) async {
    await _prefs.setDouble(key, value);
  }

  /// Get Double Data
  static double? getDouble({required String key}) {
    return _prefs.getDouble(key);
  }

  /// Save Boolean Data
  static Future<void> saveBool({required String key, required bool value}) async {
    await _prefs.setBool(key, value);
  }

  /// Get Boolean Data
  static bool? getBool({required String key}) {
    return _prefs.getBool(key);
  }

  /// Save List of Strings
  static Future<void> saveStringList({required String key, required List<String> value}) async {
    await _prefs.setStringList(key, value);
  }

  /// Get List of Strings
  static List<String>? getStringList({required String key}) {
    return _prefs.getStringList(key);
  }

  /// Remove a specific key
  static Future<void> removeKey({required String key}) async {
    await _prefs.remove(key);
  }

  /// Clear all stored data
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
