import 'package:sparko/core/error/exceptions.dart';

/// Parsed shape of the backend JSON envelope: `{ isSuccess, message, data, errors, statusCode }`.
class ApiResponseModel<T> {
  const ApiResponseModel({
    required this.isSuccess,
    required this.message,
    required this.data,
    required this.errors,
    required this.statusCode,
  });

  final bool isSuccess;
  final String message;
  final T? data;
  final List<String> errors;
  final int statusCode;

  static List<String> _stringList(dynamic raw) {
    if (raw == null) {
      return <String>[];
    }
    if (raw is List) {
      return raw.map((e) => e.toString()).toList(growable: false);
    }
    return <String>[];
  }

  /// Parses the standard wrapper from [responseBody] (typically `response.data` from Dio).
  static ApiResponseModel<Map<String, dynamic>> fromJsonMap(
    dynamic responseBody, {
    required int httpStatus,
  }) {
    if (responseBody is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format');
    }
    final dataRaw = responseBody['data'];
    return ApiResponseModel<Map<String, dynamic>>(
      isSuccess: responseBody['isSuccess'] as bool? ?? false,
      message: responseBody['message'] as String? ?? '',
      data: dataRaw is Map<String, dynamic> ? dataRaw : null,
      errors: _stringList(responseBody['errors']),
      statusCode: responseBody['statusCode'] as int? ?? httpStatus,
    );
  }

  /// Same envelope where `data` is a boolean (e.g. send-otp, verify-otp).
  static ApiResponseModel<bool> fromJsonBool(
    dynamic responseBody, {
    required int httpStatus,
  }) {
    if (responseBody is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format');
    }
    return ApiResponseModel<bool>(
      isSuccess: responseBody['isSuccess'] as bool? ?? false,
      message: responseBody['message'] as String? ?? '',
      data: responseBody['data'] as bool?,
      errors: _stringList(responseBody['errors']),
      statusCode: responseBody['statusCode'] as int? ?? httpStatus,
    );
  }

  void ensureSuccess() {
    if (isSuccess) {
      return;
    }
    final detail = errors.isNotEmpty ? errors.join('\n') : message;
    throw ServerException(detail.isNotEmpty ? detail : 'Request failed');
  }
}
