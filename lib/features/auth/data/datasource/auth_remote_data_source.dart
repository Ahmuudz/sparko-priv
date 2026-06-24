import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/core/network/auth_token_storage.dart';

import '../../domain/entities/trainee_registration_params.dart';
import '../models/api_response_model.dart';
import '../models/auth_request_models.dart';
import '../models/auth_session_model.dart';
import '../models/profile_model.dart';
import '../models/user_model.dart';
import 'auth_api_service.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String nationalId,
    required String password,
    required bool acceptTermsAndConditions,
  });

  Future<bool> getIsFirstTimeLogin({required String accessToken});

  Future<UserModel> register(TraineeRegistrationParams params);

  Future<void> sendOtp({required String nationalId});

  Future<void> verifyOtp({required String nationalId, required String otp});

  Future<UserModel> refreshToken({required String refreshToken});

  Future<void> forgetPassword({required String nationalId});

  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  });

  Future<void> logout({String? accessToken});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._apiService, this._tokenStorage);

  final AuthApiService _apiService;
  final AuthTokenStorage _tokenStorage;

  @override
  Future<UserModel> login({
    required String nationalId,
    required String password,
    required bool acceptTermsAndConditions,
  }) async {
    final response = await _request(
      () => _apiService.login(
        LoginRequest(
          identifier: nationalId,
          password: password,
          acceptTermsAndConditions: acceptTermsAndConditions,
        ),
      ),
    );
    final data = _requireMapData(response, 'Empty login payload');
    final user = _mapSession(data, nationalId);
    await _saveSessionTokens(user);
    return user;
  }

  @override
  Future<bool> getIsFirstTimeLogin({required String accessToken}) async {
    if (accessToken.isNotEmpty && _tokenStorage.accessToken != accessToken) {
      await _tokenStorage.saveAccessToken(accessToken);
    }

    final response = await _request(_apiService.getCurrentProfile);
    final data = _requireMapData(response, 'Empty profile payload');
    return ProfileModel.fromJson(data).isFirstTimeLogin;
  }

  @override
  Future<UserModel> register(TraineeRegistrationParams params) async {
    final response = await _request(() => _apiService.register(params));
    final data = _requireMapData(response, 'Empty registration payload');
    return _mapSession(data, params.nationalId, phone: params.phoneNumber);
  }

  @override
  Future<void> sendOtp({required String nationalId}) async {
    await _request(
      () => _apiService.sendOtp(IdentifierRequest(identifier: nationalId)),
    );
  }

  @override
  Future<void> verifyOtp({
    required String nationalId,
    required String otp,
  }) async {
    await _request(
      () => _apiService.verifyOtp(
        OtpVerificationRequest(identifier: nationalId, otp: otp),
      ),
    );
  }

  @override
  Future<UserModel> refreshToken({required String refreshToken}) async {
    final response = await _request(
      () => _apiService.refreshToken(RefreshTokenRequest(token: refreshToken)),
    );
    final data = _requireMapData(response, 'Empty refresh-token payload');
    final userName = data['userName'] as String? ?? '';
    final user = _mapSession(data, userName);
    await _saveSessionTokens(user);
    return user;
  }

  @override
  Future<void> forgetPassword({required String nationalId}) async {
    await _request(
      () =>
          _apiService.forgetPassword(IdentifierRequest(identifier: nationalId)),
    );
  }

  @override
  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  }) async {
    await _request(
      () => _apiService.resetPassword(
        ResetPasswordRequest(
          identifier: nationalId,
          newPassword: newPassword,
          otp: otp,
        ),
      ),
    );
  }

  @override
  Future<void> logout({String? accessToken}) async {
    if (accessToken != null && accessToken.isNotEmpty) {
      await _tokenStorage.saveAccessToken(accessToken);
    }

    try {
      await _request(() => _apiService.logout(<String, dynamic>{}));
    } finally {
      await _tokenStorage.clear();
    }
  }

  Future<ApiResponseModel<Map<String, dynamic>>> _request(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final envelope = ApiResponseModel.fromJsonMap(
        response.data,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      return envelope;
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) {
        throw mappedError;
      }
      rethrow;
    }
  }

  Map<String, dynamic> _requireMapData(
    ApiResponseModel<Map<String, dynamic>> response,
    String emptyMessage,
  ) {
    final data = response.data;
    if (data == null) {
      throw ServerException(emptyMessage);
    }
    return data;
  }

  UserModel _mapSession(
    Map<String, dynamic> data,
    String nationalId, {
    String phone = '',
  }) {
    final session = AuthSessionModel.fromJson(data, nationalIdHint: nationalId);
    return UserModel.fromAuthSession(
      session.toUser(nationalId: nationalId, phone: phone),
    );
  }

  Future<void> _saveSessionTokens(UserModel user) async {
    final accessToken = user.accessToken;
    if (accessToken == null || accessToken.isEmpty) {
      return;
    }

    await _tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: user.refreshToken,
      refreshTokenExpiration: user.refreshTokenExpiration,
    );
  }
}
