import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/validators.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'login_cubit.dart' show FormStatus;

enum ForgotStep { email, newPassword }

class ForgotPasswordState extends Equatable {
  const ForgotPasswordState({
    this.step = ForgotStep.email,
    this.email = '',
    this.emailError,
    this.linkSent = false,
    this.password = '',
    this.confirm = '',
    this.status = FormStatus.idle,
  });

  final ForgotStep step;
  final String email;
  final String? emailError;

  /// "Check your email" alert is visible.
  final bool linkSent;
  final String password;
  final String confirm;
  final FormStatus status;

  bool get canContinue => Validators.isEmail(email) && status != FormStatus.submitting;

  String? get confirmError =>
      confirm.isNotEmpty && password.isNotEmpty && confirm != password ? 'Password not matched with password above!' : null;

  bool get canCreate => password.isNotEmpty && confirm.isNotEmpty && status != FormStatus.submitting;

  ForgotPasswordState copyWith({
    ForgotStep? step,
    String? email,
    String? Function()? emailError,
    bool? linkSent,
    String? password,
    String? confirm,
    FormStatus? status,
  }) =>
      ForgotPasswordState(
        step: step ?? this.step,
        email: email ?? this.email,
        emailError: emailError != null ? emailError() : this.emailError,
        linkSent: linkSent ?? this.linkSent,
        password: password ?? this.password,
        confirm: confirm ?? this.confirm,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [step, email, emailError, linkSent, password, confirm, status];
}

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._request, this._reset) : super(const ForgotPasswordState());

  final RequestPasswordReset _request;
  final ResetPassword _reset;

  void emailChanged(String v) => emit(state.copyWith(email: v, emailError: () => null, linkSent: false));

  void dismissAlert() => emit(state.copyWith(linkSent: false));

  Future<void> sendLink() async {
    if (!state.canContinue) return;
    emit(state.copyWith(status: FormStatus.submitting));
    final r = await _request(state.email.trim());
    r.fold(
      (_) => emit(state.copyWith(
        status: FormStatus.failure,
        emailError: () => 'Email not found, please using registered email.',
      )),
      (_) => emit(state.copyWith(status: FormStatus.idle, linkSent: true)),
    );
  }

  /// Called when the user opens the reset link from their mailbox.
  void openResetLink() => emit(state.copyWith(step: ForgotStep.newPassword, linkSent: false));

  void passwordChanged(String v) => emit(state.copyWith(password: v));

  void confirmChanged(String v) => emit(state.copyWith(confirm: v));

  Future<void> createPassword() async {
    if (!state.canCreate || state.confirm != state.password) return;
    emit(state.copyWith(status: FormStatus.submitting));
    final r = await _reset(ResetPasswordParams(state.email.trim(), state.password));
    emit(state.copyWith(status: r.isSuccess ? FormStatus.success : FormStatus.failure));
  }
}
