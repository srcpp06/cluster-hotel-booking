import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Foydalanuvchilar va sessiya qurilmada (SharedPreferences) saqlanadi.
/// Demo uchun parol ochiq saqlanadi — real ilovada bu ish backend'da bo'ladi.
class AuthLocalDataSource {
  static const _usersKey = 'users';
  static const _sessionKey = 'session_email';
  static const _onboardingKey = 'onboarding_seen';

  final SharedPreferences prefs;

  AuthLocalDataSource(this.prefs) {
    if (!prefs.containsKey(_usersKey)) {
      // Demo akkaunt
      saveUsers([
        {
          'firstName': 'John',
          'lastName': 'Doe',
          'email': 'johndoe@gmail.com',
          'phone': '+10987654321',
          'password': '123456',
        },
      ]);
    }
  }

  List<Map<String, dynamic>> users() {
    final raw = prefs.getString(_usersKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  Future<void> saveUsers(List<Map<String, dynamic>> users) =>
      prefs.setString(_usersKey, jsonEncode(users));

  String? sessionEmail() => prefs.getString(_sessionKey);

  Future<void> setSession(String? email) => email == null
      ? prefs.remove(_sessionKey)
      : prefs.setString(_sessionKey, email);

  bool onboardingSeen() => prefs.getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingSeen() => prefs.setBool(_onboardingKey, true);
}
