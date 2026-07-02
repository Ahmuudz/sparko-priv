import '../entities/user.dart';
import '../repository/auth_repository.dart';

/// Refreshes JWT access token (`POST /api/auth/refresh-token`).
class RefreshTokenUseCase {
  const RefreshTokenUseCase(this._repository);

  final AuthRepository _repository;

  Future<User> call({required String refreshToken}) {
    return _repository.refreshToken(refreshToken: refreshToken);
  }
}
