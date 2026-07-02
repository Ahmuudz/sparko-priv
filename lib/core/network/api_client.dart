import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sparko/core/network/api_error_mapper.dart';
import 'package:sparko/core/network/auth_interceptor.dart';
import 'package:sparko/core/utils/constants.dart';

/// Builds the configured Dio instance used by Retrofit services.
class ApiClient {
  const ApiClient._();

  static Dio createDio({
    required AuthInterceptor authInterceptor,
    required ApiErrorMapper errorMapper,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        headers: const <String, dynamic>{
          'Content-Type': 'application/json',
          'Accept': '*/*',
        },
      ),
    );

    authInterceptor.bindDio(dio);
    dio.interceptors.add(authInterceptor);
    dio.interceptors.add(errorMapper);

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          compact: true,
          error: true,
        ),
      );
    }

    return dio;
  }
}
