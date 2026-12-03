import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/credential.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._local);

  final AuthLocalDataSource _local;

  Future<Result<T>> _guard<T>(Future<T> Function() run) async {
    try {
      return Success(await run());
    } on AuthException catch (e) {
      return Error(_map(e));
    } catch (_) {
      return const Error(UnexpectedFailure());
    }
  }

  Failure _map(AuthException e) => switch (e.code) {
        'not_found' => const NotFoundFailure('Account not found'),
        'wrong_password' => const ValidationFailure('Password is wrong, please try again!', field: 'password'),
        'already_registered' => const ConflictFailure('Account already registered'),
        'invalid_otp' => const ValidationFailure('Invalid code', field: 'otp'),
        _ => const UnexpectedFailure(),
      };

  @override
  Future<Result<User>> signIn(Credential credential, String password) =>
      _guard(() => _local.signIn(credential, password));

  @override
  Future<Result<void>> sendOtp(Credential credential) => _guard(() => _local.sendOtp(credential));

  @override
  Future<Result<User>> verifyOtp(Credential credential, String code) =>
      _guard(() => _local.verifyOtp(credential, code));

  @override
  Future<Result<bool>> isRegistered(Credential credential) async => Success(_local.find(credential) != null);

  @override
  Future<Result<void>> signUp({required String name, required Credential credential, required String password}) =>
      _guard(() => _local.signUp(name: name, c: credential, password: password));

  @override
  Future<Result<void>> requestPasswordReset(String email) => _guard(() => _local.requestPasswordReset(email));

  @override
  Future<Result<void>> resetPassword(String email, String newPassword) =>
      _guard(() => _local.resetPassword(email, newPassword));

  @override
  Future<User?> currentUser() async => _local.currentUser();

  @override
  Future<void> signOut() => _local.signOut();
}
