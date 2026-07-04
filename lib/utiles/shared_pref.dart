import 'package:shared_preferences/shared_preferences.dart';

class AuthPrefs {
  static const _usernameKey = "username";
  static const _emailKey = "email";
  static const _pass = "password";
  static const _isLoggedInKey = "isLoggedIn"; // New Key

  static Future<void> saveUser({
    required String username,
    required String email,
    String? password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, username);
    await prefs.setString(_emailKey, email);
    if (password != null) {
      await prefs.setString(_pass, password);
    }
  }

  // Set login status
  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  // Check if user is already logged in
  static Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  static Future<Map<String, String?>> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "username": prefs.getString(_usernameKey),
      "email": prefs.getString(_emailKey),
      "password": prefs.getString(_pass),
    };
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
  }
}