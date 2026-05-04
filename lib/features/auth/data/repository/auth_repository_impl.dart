import '../../domain/entities/user.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';

/// Data-layer implementation of auth repository.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<User> login({
    required String identifier,
    required String password,
  }) async {
    return _remoteDataSource.login(identifier: identifier, password: password);
  }

  @override
  Future<User> register({
    required String email,
    required String phone,
    required String password,
  }) async {
    return _remoteDataSource.register(
      email: email,
      phone: phone,
      password: password,
    );
  }

  @override
  Future<void> verifyOtp({required String code}) async {
    return _remoteDataSource.verifyOtp(code: code);
  }

  @override
  Future<void> logout() async {
    return _remoteDataSource.logout();
  }
}
