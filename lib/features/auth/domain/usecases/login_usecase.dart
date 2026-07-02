import '../entities/user.dart';
import '../repository/auth_repository.dart';

/// Logs in with national ID and password (`POST /api/auth/login`).
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<User> call({
    required String nationalId,
    required String password,
    bool acceptTermsAndConditions = true,
  }) {
    return _repository.login(
      nationalId: nationalId,
      password: password,
      acceptTermsAndConditions: acceptTermsAndConditions,
    );
  }
}
