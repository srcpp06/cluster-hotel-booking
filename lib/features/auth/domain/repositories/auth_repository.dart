import '../../../../core/error/result.dart';
import '../entities/credential.dart';
import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<Result<User>> signIn(Credential credential, String password);

  /// Sends a one-time code to the e-mail / phone of [credential].
  Future<Result<void>> sendOtp(Credential credential);

  /// Verifies the OTP. For a pending registration it also completes sign up.
  Future<Result<User>> verifyOtp(Credential credential, String code);

  Future<Result<bool>> isRegistered(Credential credential);

  /// Stores a pending registration and sends an OTP.
  Future<Result<void>> signUp({required String name, required Credential credential, required String password});

  Future<Result<void>> requestPasswordReset(String email);

  Future<Result<void>> resetPassword(String email, String newPassword);

  Future<User?> currentUser();

  Future<void> signOut();
}
