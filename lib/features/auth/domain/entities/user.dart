import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({required this.id, required this.name, this.email, this.phone, this.avatarUrl});

  final String id;
  final String name;
  final String? email;
  final String? phone;
  final String? avatarUrl;

  User copyWith({String? name, String? email, String? phone, String? avatarUrl}) => User(
        id: id,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        avatarUrl: avatarUrl ?? this.avatarUrl,
      );

  @override
  List<Object?> get props => [id, name, email, phone, avatarUrl];
}
