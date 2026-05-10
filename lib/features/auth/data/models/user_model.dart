import '../../domain/entities/user.dart';

/// Data-layer mapping for auth session user payloads.
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.phone,
    required super.nationalId,
    super.userName,
    super.roles,
    super.accessToken,
    super.refreshToken,
    super.refreshTokenExpiration,
    super.isAuthenticated,
    super.serverMessage,
  });

  factory UserModel.fromAuthSession(
    User base,
  ) {
    return UserModel(
      id: base.id,
      email: base.email,
      phone: base.phone,
      nationalId: base.nationalId,
      userName: base.userName,
      roles: base.roles,
      accessToken: base.accessToken,
      refreshToken: base.refreshToken,
      refreshTokenExpiration: base.refreshTokenExpiration,
      isAuthenticated: base.isAuthenticated,
      serverMessage: base.serverMessage,
    );
  }
}
