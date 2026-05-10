import '../entities/trainee_registration_params.dart';
import '../entities/user.dart';
import '../repository/auth_repository.dart';

/// Registers a trainee (`POST /api/auth/trainee-registration`).
class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<User> call(TraineeRegistrationParams params) {
    return _repository.register(params);
  }
}
