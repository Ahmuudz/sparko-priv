import '../../domain/entities/trainee_registration_params.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/auth_profile.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';

/// Data-layer implementation of auth repository.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<User> login({
    required String nationalId,
    required String password,
    required bool acceptTermsAndConditions,
  }) async {
    final model = await _remoteDataSource.login(
      nationalId: nationalId,
      password: password,
      acceptTermsAndConditions: acceptTermsAndConditions,
    );
    return model;
  }

  @override
  Future<AuthProfile> getIsFirstTimeLogin({required String accessToken}) {
    return _remoteDataSource.getIsFirstTimeLogin(accessToken: accessToken);
  }

  @override
  Future<User> register(TraineeRegistrationParams params) async {
    final model = await _remoteDataSource.register(params);
    return model;
  }

  @override
  Future<void> sendOtp({required String nationalId}) {
    return _remoteDataSource.sendOtp(nationalId: nationalId);
  }

  @override
  Future<void> verifyOtp({required String nationalId, required String otp}) {
    return _remoteDataSource.verifyOtp(nationalId: nationalId, otp: otp);
  }

  @override
  Future<User> refreshToken({required String refreshToken}) {
    return _remoteDataSource.refreshToken(refreshToken: refreshToken);
  }

  @override
  Future<void> forgetPassword({required String nationalId}) {
    return _remoteDataSource.forgetPassword(nationalId: nationalId);
  }

  @override
  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  }) {
    return _remoteDataSource.resetPassword(
      nationalId: nationalId,
      newPassword: newPassword,
      otp: otp,
    );
  }

  @override
  Future<void> logout({String? accessToken}) {
    return _remoteDataSource.logout(accessToken: accessToken);
  }
}
