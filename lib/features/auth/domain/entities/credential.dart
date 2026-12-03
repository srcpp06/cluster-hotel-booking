import 'package:equatable/equatable.dart';

enum CredentialType { email, phone }

/// What the user identifies with: an e-mail address or a full phone number.
class Credential extends Equatable {
  const Credential.email(this.value) : type = CredentialType.email;
  const Credential.phone(this.value) : type = CredentialType.phone;

  final CredentialType type;

  /// E-mail address, or phone number including the dial code (`+11234567`).
  final String value;

  bool get isEmail => type == CredentialType.email;

  @override
  List<Object?> get props => [type, value];
}

/// Length of the one-time verification code.
const kOtpLength = 6;
