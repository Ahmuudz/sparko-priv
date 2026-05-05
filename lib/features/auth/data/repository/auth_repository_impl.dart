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
    final userModel = await _remoteDataSource.login(
      identifier: identifier,
      password: password,
    );
    return User(
      id: userModel.id,
      email: userModel.email,
      phone: userModel.phone,
      nationalId: userModel.nationalId,
      password: userModel.password,
    );
  }

  @override
  Future<User> register({
    required String email,
    required String phone,
    required String password,
    required String nationalId,

  }) async {
    final userModel = await _remoteDataSource.register(
      email: email,
      phone: phone,
      password: password,
    );
    return User(
      id: userModel.id,
      email: userModel.email,
      phone: userModel.phone,
      nationalId: userModel.nationalId,
      password: userModel.password,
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
