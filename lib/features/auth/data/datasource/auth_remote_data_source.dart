import 'package:sparko/core/network/api_client.dart';

import '../models/user_model.dart';

/// Remote data source contract for auth endpoints.
abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String identifier,
    required String password,
  });

  Future<UserModel> register({
    required String email,
    required String phone,
    required String password,
  });

  Future<void> verifyOtp({required String code});

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<UserModel> login({
    required String identifier,
    required String password,
  }) async {
    final response = await _apiClient.post(
      '/auth/login',
      data: <String, dynamic>{'identifier': identifier, 'password': password},
    );

    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<UserModel> register({
    required String email,
    required String phone,
    required String password,
  }) async {
    final response = await _apiClient.post(
      '/auth/register',
      data: <String, dynamic>{
        'email': email,
        'phone': phone,
        'password': password,
      },
    );

    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> verifyOtp({required String code}) async {
    await _apiClient.post(
      '/auth/verify-otp',
      data: <String, dynamic>{'code': code},
    );
  }

  @override
  Future<void> logout() async {
    await _apiClient.post('/auth/logout');
  }
}
