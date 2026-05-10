import '../repository/auth_repository.dart';

/// Verifies SMS OTP (`POST /api/auth/verify-otp`).
class VerifyOtpUseCase {
  const VerifyOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String nationalId, required String otp}) {
    return _repository.verifyOtp(nationalId: nationalId, otp: otp);
  }
}
