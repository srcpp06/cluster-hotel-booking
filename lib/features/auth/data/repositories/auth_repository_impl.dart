import 'package:cluster_hotel_booking_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  /// Demo rejimida SMS/email yuborilmaydi — kod har doim shu.
  static const demoOtp = '123456';

  final AuthLocalDataSource local;

  AuthRepositoryImpl(this.local);

  Future<void> _delay() =>
      Future<void>.delayed(const Duration(milliseconds: 600));

  AppUser _toUser(Map<String, dynamic> m) => AppUser(
    firstName: m['firstName'] as String,
    lastName: m['lastName'] as String,
    email: m['email'] as String,
    phone: (m['phone'] as String?) ?? '',
  );

  String _norm(String s) => s.trim().toLowerCase().replaceAll(' ', '');

  Map<String, dynamic>? _find(String identifier) {
    final id = _norm(identifier);
    for (final u in local.users()) {
      if (_norm(u['email'] as String) == id ||
          _norm((u['phone'] as String?) ?? '') == id) {
        return u;
      }
    }
    return null;
  }

  @override
  Future<AppUser?> currentUser() async {
    final email = local.sessionEmail();
    if (email == null) return null;
    final u = _find(email);
    return u == null ? null : _toUser(u);
  }

  @override
  Future<bool> isOnboardingSeen() async => local.onboardingSeen();

  @override
  Future<void> setOnboardingSeen() => local.setOnboardingSeen();

  @override
  Future<AppUser> checkCredentials(String identifier, String password) async {
    await _delay();
    final u = _find(identifier);
    if (u == null) {
      throw const AuthException('Account not found. Please sign up.');
    }
    if (u['password'] != password) {
      throw const AuthException('Wrong password. Please try again.');
    }
    return _toUser(u);
  }

  @override
  Future<void> ensureAvailable(String identifier) async {
    await _delay();
    if (_find(identifier) != null) {
      throw const AuthException('This account is already registered.');
    }
  }

  @override
  Future<void> sendOtp(String destination) => _delay();

  @override
  Future<bool> verifyOtp(String code) async {
    await _delay();
    return code == demoOtp;
  }

  @override
  Future<AppUser> register({
    required AppUser user,
    required String password,
  }) async {
    final users = local.users()
      ..add({
        'firstName': user.firstName,
        'lastName': user.lastName,
        'email': user.email,
        'phone': user.phone,
        'password': password,
      });
    await local.saveUsers(users);
    return user;
  }

  @override
  Future<void> saveSession(AppUser user) =>
      local.setSession(user.email.isNotEmpty ? user.email : user.phone);

  @override
  Future<void> logout() => local.setSession(null);

  @override
  Future<void> ensureRegistered(String email) async {
    await _delay();
    if (_find(email) == null) {
      throw const AuthException('Email is not registered.');
    }
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await _delay();
    final users = local.users();
    for (final u in users) {
      if (_norm(u['email'] as String) == _norm(email)) {
        u['password'] = newPassword;
      }
    }
    await local.saveUsers(users);
  }

  @override
  Future<AppUser> updateProfile(AppUser user) async {
    await _delay();
    final users = local.users();
    for (final u in users) {
      if (u['email'] == user.email) {
        u['firstName'] = user.firstName;
        u['lastName'] = user.lastName;
        u['phone'] = user.phone;
      }
    }
    await local.saveUsers(users);
    return user;
  }

  @override
  Future<void> changePassword(
    String email,
    String oldPass,
    String newPass,
  ) async {
    await _delay();
    final users = local.users();
    final u = users.firstWhere((u) => u['email'] == email);
    if (u['password'] != oldPass) {
      throw const AuthException('Current password is wrong.');
    }
    u['password'] = newPass;
    await local.saveUsers(users);
  }

  @override
  Future<void> deleteAccount(String email) async {
    await _delay();
    final users = local.users()..removeWhere((u) => u['email'] == email);
    await local.saveUsers(users);
    await local.setSession(null);
  }
}
