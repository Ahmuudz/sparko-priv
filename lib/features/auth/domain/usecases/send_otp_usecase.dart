import '../repository/auth_repository.dart';

/// Requests SMS OTP (`POST /api/auth/send-otp`).
class SendOtpUseCase {
  const SendOtpUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call({required String nationalId}) {
    return _repository.sendOtp(nationalId: nationalId);
  }
}
