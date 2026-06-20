import 'package:dio/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/core/network/api_client.dart';

import '../../domain/entities/trainee_registration_params.dart';
import '../models/api_response_model.dart';
import '../models/auth_session_model.dart';
import '../models/user_model.dart';

/// Remote data source contract for auth endpoints (OpenAPI `/api/auth/*`).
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
  const AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  static const String _prefix = '/api/auth';

  int _status(Response<dynamic> response) => response.statusCode ?? 0;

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

  @override
  Future<UserModel> login({
    required String nationalId,
    required String password,
    required bool acceptTermsAndConditions,
  }) async {
    final response = await _apiClient.post(
      '$_prefix/login',
      data: <String, dynamic>{
        'identifier': nationalId,
        'loginType': 'User',
        'password': password,
        'acceptTermsAndConditions': acceptTermsAndConditions,
      },
    );
    final wrap = ApiResponseModel.fromJsonMap(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
    if (wrap.data == null) {
      throw const ServerException('Empty login payload');
    }
    return _mapSession(wrap.data!, nationalId);
  }

  @override
  Future<bool> getIsFirstTimeLogin({required String accessToken}) async {
    final response = await _apiClient.get(
      '/api/Profile/user/me',
      options: Options(
        headers: <String, String>{'Authorization': 'Bearer $accessToken'},
      ),
    );
    final wrap = ApiResponseModel.fromJsonMap(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
    final isFirstTimeLogin = wrap.data?['isFirstTimeLogin'];
    if (isFirstTimeLogin is bool) {
      return isFirstTimeLogin;
    }
    throw const ServerException('Missing profile completion status');
  }

  @override
  Future<UserModel> register(TraineeRegistrationParams params) async {
    final response = await _apiClient.post(
      '/api/user/register',
      data: params.toJson(),
    );
    final wrap = ApiResponseModel.fromJsonMap(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
    if (wrap.data == null) {
      throw const ServerException('Empty registration payload');
    }
    return _mapSession(
      wrap.data!,
      params.nationalId,
      phone: params.phoneNumber,
    );
  }

  @override
  Future<void> sendOtp({required String nationalId}) async {
    final response = await _apiClient.post(
      '$_prefix/send-otp',
      data: <String, dynamic>{'identifier': nationalId},
    );
    final wrap = ApiResponseModel.fromJsonBool(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
  }

  @override
  Future<void> verifyOtp({
    required String nationalId,
    required String otp,
  }) async {
    final response = await _apiClient.post(
      '/api/auth/otp/verify',
      data: <String, dynamic>{'identifier': nationalId, 'otp': otp},
    );
    final wrap = ApiResponseModel.fromJsonBool(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
  }

  @override
  Future<UserModel> refreshToken({required String refreshToken}) async {
    final response = await _apiClient.post(
      '$_prefix/refresh-token',
      data: <String, dynamic>{'token': refreshToken},
    );
    final wrap = ApiResponseModel.fromJsonMap(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
    if (wrap.data == null) {
      throw const ServerException('Empty refresh-token payload');
    }
    final data = wrap.data!;
    final userName = data['userName'] as String? ?? '';
    return _mapSession(data, userName);
  }

  @override
  Future<void> forgetPassword({required String nationalId}) async {
    final response = await _apiClient.post(
      '$_prefix/forget-password',
      data: <String, dynamic>{'identifier': nationalId},
    );
    final wrap = ApiResponseModel.fromJsonBool(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
  }

  @override
  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  }) async {
    final response = await _apiClient.post(
      '$_prefix/reset-password',
      data: <String, dynamic>{
        'identifier': nationalId,
        'newPassword': newPassword,
        'otp': otp,
      },
    );
    final wrap = ApiResponseModel.fromJsonBool(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
  }

  @override
  Future<void> logout({String? accessToken}) async {
    final response = await _apiClient.post(
      '$_prefix/logout',
      data: <String, dynamic>{},
      options: Options(
        headers: accessToken != null && accessToken.isNotEmpty
            ? <String, String>{'Authorization': 'Bearer $accessToken'}
            : null,
      ),
    );
    final wrap = ApiResponseModel.fromJsonBool(
      response.data,
      httpStatus: _status(response),
    );
    wrap.ensureSuccess();
  }
}
