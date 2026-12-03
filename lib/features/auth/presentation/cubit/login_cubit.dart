import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/credential.dart';
import '../../domain/usecases/auth_usecases.dart';

enum FormStatus { idle, submitting, success, failure }

class LoginState extends Equatable {
  const LoginState({
    this.tab = CredentialType.email,
    this.email = '',
    this.phone = '',
    this.country = Countries.unitedStates,
    this.password = '',
    this.status = FormStatus.idle,
    this.emailError,
    this.passwordError,
  });

  final CredentialType tab;
  final String email;
  final String phone;
  final Country country;
  final String password;
  final FormStatus status;
  final String? emailError;
  final String? passwordError;

  Credential get credential =>
      tab == CredentialType.email ? Credential.email(email.trim()) : Credential.phone('${country.dialCode}$phone');

  bool get canSubmit {
    final idOk = tab == CredentialType.email ? Validators.isEmail(email) : Validators.isPhone(phone);
    return idOk && password.isNotEmpty && status != FormStatus.submitting;
  }

  LoginState copyWith({
    CredentialType? tab,
    String? email,
    String? phone,
    Country? country,
    String? password,
    FormStatus? status,
    String? Function()? emailError,
    String? Function()? passwordError,
  }) =>
      LoginState(
        tab: tab ?? this.tab,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        country: country ?? this.country,
        password: password ?? this.password,
        status: status ?? this.status,
        emailError: emailError != null ? emailError() : this.emailError,
        passwordError: passwordError != null ? passwordError() : this.passwordError,
      );

  @override
  List<Object?> get props => [tab, email, phone, country, password, status, emailError, passwordError];
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._signIn) : super(const LoginState());

  final SignIn _signIn;

  void tabChanged(int i) => emit(state.copyWith(
        tab: CredentialType.values[i],
        status: FormStatus.idle,
        emailError: () => null,
        passwordError: () => null,
      ));

  void emailChanged(String v) => emit(state.copyWith(email: v, emailError: () => null, status: FormStatus.idle));

  void phoneChanged(String v) => emit(state.copyWith(phone: v, emailError: () => null, status: FormStatus.idle));

  void countryChanged(Country c) => emit(state.copyWith(country: c));

  void passwordChanged(String v) =>
      emit(state.copyWith(password: v, passwordError: () => null, status: FormStatus.idle));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(status: FormStatus.submitting));
    final result = await _signIn(SignInParams(state.credential, state.password));
    result.fold(
      (f) => emit(state.copyWith(
        status: FormStatus.failure,
        passwordError: () => f is ValidationFailure ? f.message : null,
        emailError: () => f is NotFoundFailure
            ? (state.tab == CredentialType.email
                ? 'Email not found, please using registered email.'
                : 'Phone not found, please using registered phone.')
            : null,
      )),
      (_) => emit(state.copyWith(status: FormStatus.success)),
    );
  }
}
