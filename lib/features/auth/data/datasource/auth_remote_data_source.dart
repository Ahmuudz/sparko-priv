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
  const AuthRemoteDataSourceImpl();

  @override
  Future<UserModel> login({
    required String identifier,
    required String password,
  }) async {
    throw UnimplementedError('Implement auth login API call.');
  }

  @override
  Future<UserModel> register({
    required String email,
    required String phone,
    required String password,
  }) async {
    throw UnimplementedError('Implement auth register API call.');
  }

  @override
  Future<void> verifyOtp({required String code}) async {
    throw UnimplementedError('Implement OTP verification API call.');
  }

  @override
  Future<void> logout() async {
    throw UnimplementedError('Implement logout API call.');
  }
}
