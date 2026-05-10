import 'package:equatable/equatable.dart';

/// Authenticated user profile returned from auth APIs (`data` payload).
///
/// Passwords are never stored on the entity; registration collects them only for requests.
class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.phone,
    required this.nationalId,
    this.userName = '',
    this.roles = const <String>[],
    this.accessToken,
    this.refreshToken,
    this.refreshTokenExpiration,
    this.isAuthenticated = false,
    this.serverMessage,
  });

  final String id;
  final String email;
  final String phone;
  final String nationalId;
  final String userName;
  final List<String> roles;
  final String? accessToken;
  final String? refreshToken;
  final String? refreshTokenExpiration;
  final bool isAuthenticated;
  final String? serverMessage;

  @override
  List<Object?> get props => <Object?>[
    id,
    email,
    phone,
    nationalId,
    userName,
    roles,
    accessToken,
    refreshToken,
    refreshTokenExpiration,
    isAuthenticated,
    serverMessage,
  ];
}
