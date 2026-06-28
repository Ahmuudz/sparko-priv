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
    this.userStatus,
    this.isRegistrationComplete,
  });

  final AuthStatus status;
  final User? user;
  final String? message;
  final bool? isFirstTimeLogin;
  final String? userStatus;
  final bool? isRegistrationComplete;

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? message,
    bool? isFirstTimeLogin,
    String? userStatus,
    bool? isRegistrationComplete,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: message ?? this.message,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      userStatus: userStatus ?? this.userStatus,
      isRegistrationComplete:
          isRegistrationComplete ?? this.isRegistrationComplete,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        user,
        message,
        isFirstTimeLogin,
        userStatus,
        isRegistrationComplete,
      ];
}
