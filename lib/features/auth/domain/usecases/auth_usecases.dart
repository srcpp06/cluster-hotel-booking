import 'package:equatable/equatable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/credential.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignInParams extends Equatable {
  const SignInParams(this.credential, this.password);
  final Credential credential;
  final String password;
  @override
  List<Object?> get props => [credential, password];
}

class SignIn implements UseCase<User, SignInParams> {
  const SignIn(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<User>> call(SignInParams p) => _repo.signIn(p.credential, p.password);
}

class SendOtp implements UseCase<void, Credential> {
  const SendOtp(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<void>> call(Credential c) => _repo.sendOtp(c);
}

class VerifyOtpParams extends Equatable {
  const VerifyOtpParams(this.credential, this.code);
  final Credential credential;
  final String code;
  @override
  List<Object?> get props => [credential, code];
}

class VerifyOtp implements UseCase<User, VerifyOtpParams> {
  const VerifyOtp(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<User>> call(VerifyOtpParams p) => _repo.verifyOtp(p.credential, p.code);
}

class CheckRegistered implements UseCase<bool, Credential> {
  const CheckRegistered(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<bool>> call(Credential c) => _repo.isRegistered(c);
}

class SignUpParams extends Equatable {
  const SignUpParams({required this.name, required this.credential, required this.password});
  final String name;
  final Credential credential;
  final String password;
  @override
  List<Object?> get props => [name, credential, password];
}

class SignUp implements UseCase<void, SignUpParams> {
  const SignUp(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<void>> call(SignUpParams p) =>
      _repo.signUp(name: p.name, credential: p.credential, password: p.password);
}

class RequestPasswordReset implements UseCase<void, String> {
  const RequestPasswordReset(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<void>> call(String email) => _repo.requestPasswordReset(email);
}

class ResetPasswordParams extends Equatable {
  const ResetPasswordParams(this.email, this.newPassword);
  final String email;
  final String newPassword;
  @override
  List<Object?> get props => [email, newPassword];
}

class ResetPassword implements UseCase<void, ResetPasswordParams> {
  const ResetPassword(this._repo);
  final AuthRepository _repo;
  @override
  Future<Result<void>> call(ResetPasswordParams p) => _repo.resetPassword(p.email, p.newPassword);
}

class GetCurrentUser {
  const GetCurrentUser(this._repo);
  final AuthRepository _repo;
  Future<User?> call() => _repo.currentUser();
}

class SignOut {
  const SignOut(this._repo);
  final AuthRepository _repo;
  Future<void> call() => _repo.signOut();
}
