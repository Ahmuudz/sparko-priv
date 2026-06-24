import '../../domain/entities/user.dart';

/// Nested `data` object for login / refresh-token success payloads.
class AuthSessionModel {
  const AuthSessionModel({
    required this.userName,
    required this.email,
    required this.roles,
    required this.isAuthenticated,
    this.serverMessage,
    this.accessToken,
    this.refreshToken,
    this.refreshTokenExpiration,
    this.nationalId,
  });

  final String? serverMessage;
  final bool isAuthenticated;
  final String userName;
  final String email;
  final List<String> roles;
  final String? accessToken;
  final String? refreshToken;
  final String? refreshTokenExpiration;

  /// Preserved when we already know national id from the request (login).
  final String? nationalId;

  factory AuthSessionModel.fromJson(
    Map<String, dynamic> json, {
    String? nationalIdHint,
  }) {
    final rolesRaw = json['roles'];
    final roles = rolesRaw is List
        ? rolesRaw.map((e) => e.toString()).toList(growable: false)
        : <String>[];

    return AuthSessionModel(
      serverMessage: json['message'] as String?,
      isAuthenticated: json['isAuthenticated'] as bool? ?? false,
      userName: json['userName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      roles: roles,
      accessToken: json['token'] as String? ?? json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      refreshTokenExpiration: json['refreshTokenExpiration'] as String?,
      nationalId: nationalIdHint,
    );
  }

  User toUser({required String nationalId, String phone = ''}) {
    return User(
      id: userName.isNotEmpty ? userName : nationalId,
      email: email,
      phone: phone,
      nationalId: nationalId,
      userName: userName,
      roles: roles,
      accessToken: accessToken,
      refreshToken: refreshToken,
      refreshTokenExpiration: refreshTokenExpiration,
      isAuthenticated: isAuthenticated,
      serverMessage: serverMessage,
    );
  }
}
