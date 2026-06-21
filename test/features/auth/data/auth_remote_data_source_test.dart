import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retrofit/dio.dart';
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

      expect(result, isTrue);
    });

    test('maps profile isFirstTimeLogin false', () async {
      final dataSource = await _buildDataSource(isFirstTimeLogin: false);

      final result = await dataSource.getIsFirstTimeLogin(
        accessToken: 'access',
      );

      expect(result, isFalse);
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
  const _ProfileApiServiceFake(this.isFirstTimeLogin);

  final bool isFirstTimeLogin;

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
  Future<HttpResponse<dynamic>> logout(Map<String, dynamic> body) {
    throw UnimplementedError();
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
