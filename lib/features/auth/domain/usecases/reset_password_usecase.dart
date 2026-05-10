import '../repository/auth_repository.dart';

/// Completes password reset after OTP (`POST /api/auth/reset-password`).
class ResetPasswordUseCase {
  const ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({
    required String nationalId,
    required String newPassword,
    required String otp,
  }) {
    return _repository.resetPassword(
      nationalId: nationalId,
      newPassword: newPassword,
      otp: otp,
    );
  }
}
