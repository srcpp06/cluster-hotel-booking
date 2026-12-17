import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';

/// Xatolikni UI'ga tushunarli matn bilan yetkazish uchun.
class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}

abstract class AuthRepository {
  /// Saqlangan sessiya (ilova qayta ochilganda).
  Future<AppUser?> currentUser();

  Future<bool> isOnboardingSeen();
  Future<void> setOnboardingSeen();

  /// Login ma'lumotlarini tekshiradi va OTP yuboradi. [identifier] — email yoki telefon.
  Future<AppUser> checkCredentials(String identifier, String password);

  /// Ro'yxatdan o'tishdan oldin email/telefon bandligini tekshiradi.
  Future<void> ensureAvailable(String identifier);

  Future<void> sendOtp(String destination);
  Future<bool> verifyOtp(String code);

  Future<AppUser> register({required AppUser user, required String password});

  Future<void> saveSession(AppUser user);
  Future<void> logout();

  Future<void> ensureRegistered(String email);
  Future<void> resetPassword(String email, String newPassword);

  Future<AppUser> updateProfile(AppUser user);
  Future<void> changePassword(String email, String oldPass, String newPass);
  Future<void> deleteAccount(String email);
}
