import 'package:dio/dio.dart';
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

    throw const ServerException('Unknown mock GET endpoint');
  }

  Future<Response<dynamic>> _mockPost(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    if (data is Map<String, dynamic> && data['simulateTimeout'] == true) {
      throw const NetworkException('Request timed out');
    }

    if (path == '/auth/login') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final password = payload['password'] as String? ?? '';
      final identifier = payload['identifier'] as String? ?? '';

      if (password != '12345678') {
        throw const ServerException('Invalid login credentials');
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{
          'id': 'usr_login_001',
          'email': identifier.contains('@') ? identifier : 'user@sparko.app',
          'phone': identifier.contains('@') ? '500000001' : identifier,
        },
      );
    }

    if (path == '/auth/register') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final email = payload['email'] as String? ?? '';
      final phone = payload['phone'] as String? ?? '';

      if (email.contains('taken')) {
        throw const ServerException('Email is already in use');
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 201,
        data: <String, dynamic>{
          'id': 'usr_reg_001',
          'email': email,
          'phone': phone,
        },
      );
    }

    if (path == '/auth/verify-otp') {
      final payload = data as Map<String, dynamic>? ?? <String, dynamic>{};
      final code = payload['code'] as String? ?? '';
      if (code != '123456') {
        throw const ServerException('Invalid verification code');
      }

      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{'verified': true},
      );
    }

    if (path == '/auth/logout') {
      return Response<dynamic>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: <String, dynamic>{'success': true},
      );
    }

    throw const ServerException('Unknown mock POST endpoint');
  }

  AppException _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException('Request timed out');
      case DioExceptionType.badResponse:
        return ServerException(
          'Server returned ${error.response?.statusCode ?? 'unknown'}',
        );
      case DioExceptionType.connectionError:
        return const NetworkException('Network connection error');
      default:
        return AppException(error.message ?? 'Unexpected network error');
    }
  }
}
