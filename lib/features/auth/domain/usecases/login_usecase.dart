import '../entities/user.dart';
import '../repository/auth_repository.dart';

/// Use case that handles login flow.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<User> call({required String identifier, required String password}) {
    return _repository.login(identifier: identifier, password: password);
  }
}
