import '../repository/auth_repository.dart';

/// Revokes refresh tokens for the current session (`POST /api/auth/logout`).
class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({String? accessToken}) {
    return _repository.logout(accessToken: accessToken);
  }
}
