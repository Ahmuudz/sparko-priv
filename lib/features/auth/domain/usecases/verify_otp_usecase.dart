import '../repository/auth_repository.dart';

/// Use case that handles OTP verification.
class VerifyOtpUseCase {
  const VerifyOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String code}) {
    return _repository.verifyOtp(code: code);
  }
}
