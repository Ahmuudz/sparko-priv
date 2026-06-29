import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/error/exceptions.dart';

class ApiErrorMapper extends Interceptor {
  const ApiErrorMapper();

  AppException map(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(AppStrings.errorNetworkTimeout);
      case DioExceptionType.badResponse:
        return ServerException(_messageFromResponse(error.response));
      case DioExceptionType.connectionError:
        return NetworkException(AppStrings.errorNetworkUnavailable);
      default:
        return AppException(error.message ?? AppStrings.errorNetworkGeneric);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appException = map(err);
    debugPrint('[API Error] Status: ${err.response?.statusCode}, Error: $appException, Response: ${err.response?.data}');
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: appException,
        message: err.message,
        stackTrace: err.stackTrace,
      ),
    );
  }

  String _messageFromResponse(Response<dynamic>? response) {
    var body = response?.data;
    if (body is String && body.trim().startsWith('{')) {
      try {
        body = jsonDecode(body);
      } catch (_) {}
    }
    if (body is Map) {
      final message = body['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return AppStrings.errorHttpFailure(response?.statusCode);
  }
}
