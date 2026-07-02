import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/features/auth/data/datasource/auth_api_service.dart';
import 'package:sparko/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:sparko/features/auth/data/models/auth_request_models.dart';
import 'package:sparko/features/auth/domain/entities/trainee_registration_params.dart';

void main() {
  group('AuthRemoteDataSource', () {
    test('maps profile isFirstTimeLogin true', () async {
      final dataSource = await _buildDataSource(isFirstTimeLogin: true);

      final result = await dataSource.getIsFirstTimeLogin(
        accessToken: 'access',
      );

      expect(result.isFirstTimeLogin, isTrue);
    });

    test('maps profile isFirstTimeLogin false', () async {
      final dataSource = await _buildDataSource(isFirstTimeLogin: false);

      final result = await dataSource.getIsFirstTimeLogin(
        accessToken: 'access',
      );

      expect(result.isFirstTimeLogin, isFalse);
    });

    test('logout clears auth tokens after success', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final preferences = await SharedPreferences.getInstance();
      final tokenStorage = AuthTokenStorage(preferences);
      await tokenStorage.saveTokens(
        accessToken: 'access',
        refreshToken: 'refresh',
        refreshTokenExpiration: 'expires',
      );
      final dataSource = AuthRemoteDataSourceImpl(
        const _ProfileApiServiceFake(false),
        tokenStorage,
      );

      await dataSource.logout();

      expect(tokenStorage.accessToken, isNull);
      expect(tokenStorage.refreshToken, isNull);
      expect(tokenStorage.refreshTokenExpiration, isNull);
    });

    test('logout clears auth tokens when endpoint fails', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final preferences = await SharedPreferences.getInstance();
      final tokenStorage = AuthTokenStorage(preferences);
      await tokenStorage.saveTokens(
        accessToken: 'access',
        refreshToken: 'refresh',
        refreshTokenExpiration: 'expires',
      );
      final dataSource = AuthRemoteDataSourceImpl(
        const _ProfileApiServiceFake(false, logoutThrows: true),
        tokenStorage,
      );

      await expectLater(dataSource.logout(), throwsA(isA<ServerException>()));

      expect(tokenStorage.accessToken, isNull);
      expect(tokenStorage.refreshToken, isNull);
      expect(tokenStorage.refreshTokenExpiration, isNull);
    });
  });
}

Future<AuthRemoteDataSource> _buildDataSource({
  required bool isFirstTimeLogin,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final preferences = await SharedPreferences.getInstance();
  return AuthRemoteDataSourceImpl(
    _ProfileApiServiceFake(isFirstTimeLogin),
    AuthTokenStorage(preferences),
  );
}

class _ProfileApiServiceFake implements AuthApiService {
  const _ProfileApiServiceFake(
    this.isFirstTimeLogin, {
    this.logoutThrows = false,
  });

  final bool isFirstTimeLogin;
  final bool logoutThrows;

  @override
  Future<HttpResponse<dynamic>> getCurrentProfile() async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{'isFirstTimeLogin': isFirstTimeLogin},
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> forgetPassword(IdentifierRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> login(LoginRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> logout(Map<String, dynamic> body) async {
    if (logoutThrows) {
      throw const ServerException('Logout failed');
    }
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': true,
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> refreshToken(RefreshTokenRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> register(TraineeRegistrationParams body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> resetPassword(ResetPasswordRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> sendOtp(IdentifierRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> verifyOtp(OtpVerificationRequest body) {
    throw UnimplementedError();
  }

  HttpResponse<dynamic> _response(Map<String, dynamic> body) {
    final response = Response<dynamic>(
      data: body,
      requestOptions: RequestOptions(path: '/api/Profile/user/me'),
      statusCode: 200,
    );
    return HttpResponse<dynamic>(body, response);
  }
}
