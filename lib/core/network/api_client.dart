import 'package:dio/dio.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/core/utils/constants.dart';

/// Central API client abstraction point for all remote requests.
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Dio get dio => _dio;

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (AppConstants.useMockApi) {
      return _mockGet(path, queryParameters: queryParameters, options: options);
    }

    try {
      return await _dio
          .get<dynamic>(
            path,
            queryParameters: queryParameters,
            options: options,
          )
          .timeout(AppConstants.apiTimeout);
    } on DioException catch (error) {
      throw _mapDioError(error);
    }
  }

  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (AppConstants.useMockApi) {
      return _mockPost(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    }

    try {
      return await _dio
          .post<dynamic>(
            path,
            data: data,
            queryParameters: queryParameters,
            options: options,
          )
          .timeout(AppConstants.apiTimeout);
    } on DioException catch (error) {
      throw _mapDioError(error);
    }
  }

  Future<Response<dynamic>> _mockGet(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));

    if (path == '/health') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{'status': 'ok'},
      );
    }

    if (path == '/api/Profile/user/me') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'Success',
          'data': <String, dynamic>{'isFirstTimeLogin': true},
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    throw ServerException(AppStrings.errorMockUnknownEndpoint);
  }

  Future<Response<dynamic>> _mockPost(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    if (data is Map<String, dynamic> && data['simulateTimeout'] == true) {
      throw NetworkException(AppStrings.errorNetworkTimeout);
    }

    if (path == '/api/auth/login') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final password = payload['password'] as String? ?? '';
      final identifier =
          payload['identifier'] as String? ??
          payload['nationalId'] as String? ??
          '';

      if (password != '12345678') {
        throw ServerException(AppStrings.errorInvalidLogin);
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock login',
          'data': <String, dynamic>{
            'message': null,
            'isAuthenticated': true,
            'userName': identifier.isNotEmpty ? identifier : '0570702600',
            'email': 'user22@example.com',
            'roles': <String>['Trainee'],
            'token': 'mock.access.jwt',
            'errors': null,
            'refreshToken': 'mock.refresh.token',
            'refreshTokenExpiration': '2026-12-31T12:00:00Z',
          },
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    if (path == '/api/user/registration' ||
        path == '/api/auth/trainee-registration' ||
        path == '/api/user/register') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final email = payload['email'] as String? ?? '';

      if (email.contains('taken')) {
        throw ServerException(AppStrings.errorEmailAlreadyUsed);
      }

      final fullName = payload['fullName'] as String? ?? 'Trainee';
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 201,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock registration',
          'data': <String, dynamic>{
            'message': 'mock registration',
            'isAuthenticated': false,
            'userName': fullName,
            'email': payload['email'] as String? ?? 'user@sparko.app',
            'roles': <String>['Trainee'],
            'token': null,
            'errors': null,
            'refreshToken': null,
            'refreshTokenExpiration': '0001-01-01T00:00:00',
          },
          'errors': <dynamic>[],
          'statusCode': 201,
        },
      );
    }

    if (path == '/api/auth/send-otp' || path == '/api/auth/forget-password') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock otp sent',
          'data': true,
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    if (path == '/api/auth/verify-otp' || path == '/api/auth/otp/verify') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final otp = payload['otp'] as String? ?? '';
      if (otp != '112233') {
        throw ServerException(AppStrings.errorInvalidOtp);
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock verify',
          'data': true,
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    if (path == '/api/auth/refresh-token') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock refresh',
          'data': <String, dynamic>{
            'message': null,
            'isAuthenticated': true,
            'userName': '0570702600',
            'email': 'user22@example.com',
            'roles': <String>['Trainee'],
            'token': 'mock.access.jwt.refreshed',
            'errors': null,
            'refreshToken': 'mock.refresh.token.new',
            'refreshTokenExpiration': '2026-12-31T12:00:00Z',
          },
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    if (path == '/api/auth/reset-password') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final otp = payload['otp'] as String? ?? '';
      if (otp != '112233') {
        throw ServerException(AppStrings.errorInvalidOtp);
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock reset',
          'data': true,
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    if (path == '/api/auth/logout') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'isSuccess': true,
          'message': 'mock logout',
          'data': true,
          'errors': <dynamic>[],
          'statusCode': 200,
        },
      );
    }

    throw ServerException(AppStrings.errorMockUnknownEndpoint);
  }

  AppException _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(AppStrings.errorNetworkTimeout);
      case DioExceptionType.badResponse:
        final body = error.response?.data;
        if (body is Map) {
          final msg = body['message'];
          if (msg is String && msg.isNotEmpty) {
            return ServerException(msg);
          }
        }
        return ServerException(
          AppStrings.errorHttpFailure(error.response?.statusCode),
        );
      case DioExceptionType.connectionError:
        return NetworkException(AppStrings.errorNetworkUnavailable);
      default:
        return AppException(error.message ?? AppStrings.errorNetworkGeneric);
    }
  }
}
