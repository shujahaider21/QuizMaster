import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> _init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<void> saveLocalUser(Map<String, dynamic> data) async {
    await _init();
    await _prefs!.setString('local_user', jsonEncode(data));
  }

  static Future<Map<String, dynamic>?> getLocalUser() async {
    await _init();
    final s = _prefs!.getString('local_user');
    if (s == null) return null;
    return jsonDecode(s);
  }

  static Future<void> clearLocalUser() async {
    await _init();
    await _prefs!.remove('local_user');
  }

  static Future<void> saveString(String key, String value) async {
    await _init();
    await _prefs!.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    await _init();
    return _prefs!.getString(key);
  }
}
