import 'package:equatable/equatable.dart';

/// Lightweight profile verification entity returned after login or app refresh
/// to evaluate user state and entity registration status.
class AuthProfile extends Equatable {
  const AuthProfile({
    required this.isFirstTimeLogin,
    this.status,
    required this.isRegistrationComplete,
  });

  final bool isFirstTimeLogin;
  final String? status;
  final bool isRegistrationComplete;

  @override
  List<Object?> get props => [isFirstTimeLogin, status, isRegistrationComplete];
}
