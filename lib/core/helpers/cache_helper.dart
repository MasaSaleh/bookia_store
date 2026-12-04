import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  CacheHelper._();

  static const String _tokenKey = 'token';
  static const String _nameKey = 'user_name';
  static const String _emailKey = 'user_email';
  static const String _idKey = 'user_id';
  static const String _darkKey = 'dark_mode';

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static String? get token => _prefs?.getString(_tokenKey);
  static String? get userName => _prefs?.getString(_nameKey);
  static String? get userEmail => _prefs?.getString(_emailKey);
  static String? get userId => _prefs?.getString(_idKey);

  static bool get isLoggedIn => (token ?? '').isNotEmpty;

  static bool get isDarkMode => _prefs?.getBool(_darkKey) ?? false;

  static Future<void> setDarkMode(bool value) async {
    await _prefs?.setBool(_darkKey, value);
  }

  static Future<void> saveUser({
    required String token,
    required String name,
    required String email,
  }) async {
    await _prefs?.setString(_tokenKey, token);
    await _prefs?.setString(_nameKey, name);
    await _prefs?.setString(_emailKey, email);
  }

  static Future<void> saveToken(String token) async {
    await _prefs?.setString(_tokenKey, token);
  }

  static Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    await _prefs?.setString(_nameKey, name);
    await _prefs?.setString(_emailKey, email);
  }

  static Future<void> saveUserId(String id) async {
    await _prefs?.setString(_idKey, id);
  }

  static Future<void> clearUser() async {
    await _prefs?.remove(_idKey);
    await _prefs?.remove(_tokenKey);
    await _prefs?.remove(_nameKey);
    await _prefs?.remove(_emailKey);
  }
}
