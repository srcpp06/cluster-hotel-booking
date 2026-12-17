import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  const AppUser({
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone = '',
  });

  String get fullName => '$firstName $lastName'.trim();

  AppUser copyWith({String? firstName, String? lastName, String? phone}) =>
      AppUser(
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        email: email,
        phone: phone ?? this.phone,
      );

  @override
  List<Object?> get props => [firstName, lastName, email, phone];
}
