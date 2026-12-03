import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/countries.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/credential.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'login_cubit.dart' show FormStatus;

enum SignUpStep { account, review, verification, alreadyRegistered }

class SignUpState extends Equatable {
  const SignUpState({
    this.step = SignUpStep.account,
    this.tab = CredentialType.email,
    this.name = '',
    this.email = '',
    this.phone = '',
    this.country = Countries.unitedStates,
    this.password = '',
    this.confirm = '',
    this.agreed = false,
    this.otp = '',
    this.status = FormStatus.idle,
  });

  final SignUpStep step;
  final CredentialType tab;
  final String name;
  final String email;
  final String phone;
  final Country country;
  final String password;
  final String confirm;
  final bool agreed;
  final String otp;
  final FormStatus status;

  Credential get credential =>
      tab == CredentialType.email ? Credential.email(email.trim()) : Credential.phone('${country.dialCode}$phone');

  String? get confirmError =>
      confirm.isNotEmpty && password.isNotEmpty && confirm != password ? 'Password not matched with password above!' : null;

  bool get canSignUp {
    final idOk = tab == CredentialType.email ? Validators.isEmail(email) : Validators.isPhone(phone);
    return Validators.isName(name) && idOk && Validators.isPassword(password) && confirm == password;
  }

  /// Number of filled progress segments for the current step.
  int get progress => switch (step) {
        SignUpStep.account || SignUpStep.alreadyRegistered => 0,
        SignUpStep.review => 1,
        SignUpStep.verification => 2,
      };

  SignUpState copyWith({
    SignUpStep? step,
    CredentialType? tab,
    String? name,
    String? email,
    String? phone,
    Country? country,
    String? password,
    String? confirm,
    bool? agreed,
    String? otp,
    FormStatus? status,
  }) =>
      SignUpState(
        step: step ?? this.step,
        tab: tab ?? this.tab,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        country: country ?? this.country,
        password: password ?? this.password,
        confirm: confirm ?? this.confirm,
        agreed: agreed ?? this.agreed,
        otp: otp ?? this.otp,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props =>
      [step, tab, name, email, phone, country, password, confirm, agreed, otp, status];
}

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._checkRegistered, this._signUp, this._verifyOtp) : super(const SignUpState());

  final CheckRegistered _checkRegistered;
  final SignUp _signUp;
  final VerifyOtp _verifyOtp;

  void tabChanged(int i) => emit(state.copyWith(tab: CredentialType.values[i]));
  void nameChanged(String v) => emit(state.copyWith(name: v));
  void emailChanged(String v) => emit(state.copyWith(email: v));
  void phoneChanged(String v) => emit(state.copyWith(phone: v));
  void countryChanged(Country c) => emit(state.copyWith(country: c));
  void passwordChanged(String v) => emit(state.copyWith(password: v));
  void confirmChanged(String v) => emit(state.copyWith(confirm: v));
  void agreedChanged(bool v) => emit(state.copyWith(agreed: v));

  /// Prefills the form from a social provider and jumps to the review step.
  void prefillFromSocial({required String name, required String email}) => emit(state.copyWith(
        tab: CredentialType.email,
        name: name,
        email: email,
      ));

  Future<void> submitAccount() async {
    if (!state.canSignUp) return;
    emit(state.copyWith(status: FormStatus.submitting));
    final registered = await _checkRegistered(state.credential);
    final exists = registered.fold((_) => false, (v) => v);
    emit(state.copyWith(
      status: FormStatus.idle,
      step: exists ? SignUpStep.alreadyRegistered : SignUpStep.review,
    ));
  }

  void back() {
    switch (state.step) {
      case SignUpStep.review:
      case SignUpStep.alreadyRegistered:
        emit(state.copyWith(step: SignUpStep.account));
      case SignUpStep.verification:
        emit(state.copyWith(step: SignUpStep.review, otp: ''));
      case SignUpStep.account:
        break;
    }
  }

  Future<void> confirmReview() async {
    if (!state.agreed) return;
    emit(state.copyWith(status: FormStatus.submitting));
    final r = await _signUp(SignUpParams(name: state.name, credential: state.credential, password: state.password));
    emit(state.copyWith(
      status: FormStatus.idle,
      step: r.isSuccess ? SignUpStep.verification : SignUpStep.alreadyRegistered,
    ));
  }

  Future<void> otpDigit(String d) async {
    if (state.otp.length >= kOtpLength || state.status == FormStatus.submitting) return;
    final otp = state.otp + d;
    emit(state.copyWith(otp: otp));
    if (otp.length == kOtpLength) {
      emit(state.copyWith(status: FormStatus.submitting));
      final r = await _verifyOtp(VerifyOtpParams(state.credential, otp));
      emit(state.copyWith(status: r.isSuccess ? FormStatus.success : FormStatus.failure));
    }
  }

  void otpBackspace() {
    if (state.otp.isEmpty || state.status == FormStatus.submitting) return;
    emit(state.copyWith(otp: state.otp.substring(0, state.otp.length - 1), status: FormStatus.idle));
  }
}
