import 'package:dio/dio.dart';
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
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: map(err),
        message: err.message,
        stackTrace: err.stackTrace,
      ),
    );
  }

  String _messageFromResponse(Response<dynamic>? response) {
    final body = response?.data;
    if (body is Map) {
      final message = body['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return AppStrings.errorHttpFailure(response?.statusCode);
  }
}
