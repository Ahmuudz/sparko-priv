import 'package:equatable/equatable.dart';

import '../../domain/entities/user.dart';

enum AuthStatus { initial, loading, success, error }

/// Immutable auth state used by AuthCubit.
class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.message,
    this.isFirstTimeLogin,
  });

  final AuthStatus status;
  final User? user;
  final String? message;
  final bool? isFirstTimeLogin;

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? message,
    bool? isFirstTimeLogin,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: message ?? this.message,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, user, message, isFirstTimeLogin];
}
