import '../entities/trainee_registration_params.dart';
import '../entities/user.dart';
import '../entities/auth_profile.dart';

/// Domain contract for authentication operations (aligned with `/api/auth/*`).
abstract class AuthRepository {
  Future<User> login({
    required String nationalId,
    required String password,
    required bool acceptTermsAndConditions,
  });

  Future<AuthProfile> getIsFirstTimeLogin({required String accessToken});

  Future<User> register(TraineeRegistrationParams params);

  Future<void> sendOtp({required String nationalId});

  Future<void> verifyOtp({required String nationalId, required String otp});

  Future<User> refreshToken({required String refreshToken});

  Future<void> forgetPassword({required String nationalId});

  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  });

  Future<void> logout({String? accessToken});
}
