import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Ilova bo'ylab sessiya holati: user == null bo'lsa — mehmon (guest).
class AuthState extends Equatable {
  final AppUser? user;
  final bool initialized;

  const AuthState({this.user, this.initialized = false});

  bool get isLoggedIn => user != null;

  @override
  List<Object?> get props => [user, initialized];
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(const AuthState());

  Future<void> restoreSession() async {
    final user = await repository.currentUser();
    emit(AuthState(user: user, initialized: true));
  }

  Future<void> login(AppUser user) async {
    await repository.saveSession(user);
    emit(AuthState(user: user, initialized: true));
  }

  Future<void> updateProfile(AppUser user) async {
    final updated = await repository.updateProfile(user);
    emit(AuthState(user: updated, initialized: true));
  }

  Future<void> logout() async {
    await repository.logout();
    emit(const AuthState(initialized: true));
  }

  Future<void> deleteAccount() async {
    final email = state.user?.email;
    if (email != null) await repository.deleteAccount(email);
    emit(const AuthState(initialized: true));
  }
}
