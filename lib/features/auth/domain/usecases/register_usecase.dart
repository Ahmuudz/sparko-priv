import '../entities/user.dart';
import '../repository/auth_repository.dart';

/// Use case that handles account creation flow.
class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<User> call({
    required String email,
    required String phone,
    required String password,
    required String nationalId,
  }) {
    return _repository.register(email: email, phone: phone, password: password, nationalId: nationalId);
  }
}
