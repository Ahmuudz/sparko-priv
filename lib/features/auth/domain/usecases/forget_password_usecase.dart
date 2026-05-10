import '../repository/auth_repository.dart';

/// Starts password reset via SMS OTP (`POST /api/auth/forget-password`).
class ForgetPasswordUseCase {
  const ForgetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String nationalId}) {
    return _repository.forgetPassword(nationalId: nationalId);
  }
}
