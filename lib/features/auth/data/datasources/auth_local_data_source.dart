import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/credential.dart';
import '../models/user_model.dart';

class AuthException implements Exception {
  const AuthException(this.code);

  /// `not_found`, `wrong_password`, `already_registered`, `invalid_otp`.
  final String code;
}

/// Offline stand-in for an auth backend. Users are persisted in
/// SharedPreferences so registrations survive app restarts.
class AuthLocalDataSource {
  AuthLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static const _usersKey = 'auth.users';
  static const _sessionKey = 'auth.session';
  

  /// Demo account that is always available.
  static const demoUser = UserModel(
    id: 'u_1',
    name: 'John Doe',
    email: 'johndoe@gmail.com',
    phone: '+1123456789',
    password: 'password123',
  );

  final Map<String, UserModel> _pending = {};

  List<UserModel> _users() {
    final raw = _prefs.getString(_usersKey);
    final list = raw == null
        ? <UserModel>[]
        : (jsonDecode(raw) as List).map((e) => UserModel.fromJson(e as Map<String, dynamic>)).toList();
    if (!list.any((u) => u.id == demoUser.id)) list.insert(0, demoUser);
    return list;
  }

  Future<void> _save(List<UserModel> users) =>
      _prefs.setString(_usersKey, jsonEncode(users.map((u) => u.toJson()).toList()));

  UserModel? find(Credential c) {
    final v = c.value.trim().toLowerCase();
    for (final u in _users()) {
      if (c.isEmail ? u.email?.toLowerCase() == v : u.phone == v) return u;
    }
    return null;
  }

  Future<UserModel> signIn(Credential c, String password) async {
    await _latency();
    final user = find(c);
    if (user == null) throw const AuthException('not_found');
    if (user.password != password) throw const AuthException('wrong_password');
    await _prefs.setString(_sessionKey, user.id);
    return user;
  }

  Future<void> sendOtp(Credential c) => _latency();

  Future<UserModel> verifyOtp(Credential c, String code) async {
    await _latency();
    if (code.length != kOtpLength || int.tryParse(code) == null) throw const AuthException('invalid_otp');
    final pending = _pending.remove(c.value);
    final user = pending ?? find(c);
    if (user == null) throw const AuthException('not_found');
    if (pending != null) await _save([..._users(), pending]);
    await _prefs.setString(_sessionKey, user.id);
    return user;
  }

  Future<void> signUp({required String name, required Credential c, required String password}) async {
    await _latency();
    if (find(c) != null) throw const AuthException('already_registered');
    _pending[c.value] = UserModel(
      id: 'u_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      email: c.isEmail ? c.value.trim() : null,
      phone: c.isEmail ? null : c.value,
      password: password,
    );
  }

  Future<void> requestPasswordReset(String email) async {
    await _latency();
    if (find(Credential.email(email)) == null) throw const AuthException('not_found');
  }

  Future<void> resetPassword(String email, String newPassword) async {
    await _latency();
    final users = _users();
    final i = users.indexWhere((u) => u.email?.toLowerCase() == email.toLowerCase());
    if (i < 0) throw const AuthException('not_found');
    users[i] = users[i].withPassword(newPassword);
    await _save(users);
  }

  UserModel? currentUser() {
    final id = _prefs.getString(_sessionKey);
    if (id == null) return null;
    for (final u in _users()) {
      if (u.id == id) return u;
    }
    return null;
  }

  Future<void> signOut() => _prefs.remove(_sessionKey);

  Future<void> _latency() => Future<void>.delayed(const Duration(milliseconds: 400));
}
