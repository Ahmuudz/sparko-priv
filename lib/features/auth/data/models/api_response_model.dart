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
      return raw.map(_errorMessage).toList(growable: false);
    }
    return <String>[];
  }

  static String _errorMessage(dynamic raw) {
    if (raw is Map) {
      final field = raw['field'];
      final messages = raw['messages'];
      if (messages is List && messages.isNotEmpty) {
        final details = messages
            .map((message) => message.toString())
            .join('\n');
        if (field is String && field.isNotEmpty) {
          return '$field: $details';
        }
        return details;
      }
    }
    return raw.toString();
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

  static ApiResponseModel<String> fromJsonString(
    dynamic responseBody, {
    required int httpStatus,
  }) {
    if (responseBody is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format');
    }
    final rawData = responseBody['data'];
    String? parsedData;
    if (rawData is String) {
      parsedData = rawData;
    } else if (rawData is Map) {
      parsedData = rawData['imageUrl']?.toString() ??
          rawData['avatarUrl']?.toString() ??
          rawData['url']?.toString();
    }
    return ApiResponseModel<String>(
      isSuccess: responseBody['isSuccess'] as bool? ?? false,
      message: responseBody['message'] as String? ?? '',
      data: parsedData,
      errors: _stringList(responseBody['errors']),
      statusCode: responseBody['statusCode'] as int? ?? httpStatus,
    );
  }

  static ApiResponseModel<List<String>> fromJsonList(
    dynamic responseBody, {
    required int httpStatus,
  }) {
    if (responseBody is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format');
    }
    final dataRaw = responseBody['data'];
    return ApiResponseModel<List<String>>(
      isSuccess: responseBody['isSuccess'] as bool? ?? false,
      message: responseBody['message'] as String? ?? '',
      data: dataRaw is List ? dataRaw.map((e) => e.toString()).toList() : null,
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
