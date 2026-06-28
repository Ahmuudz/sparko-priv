import 'dart:convert';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/alerts/data/datasource/alerts_api_service.dart';
import 'package:sparko/features/alerts/data/models/notification_model.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';

abstract class AlertsRemoteDataSource {
  Future<List<NotificationModel>> getNotifications({bool? isUnread});
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
}

class AlertsRemoteDataSourceImpl implements AlertsRemoteDataSource {
  const AlertsRemoteDataSourceImpl(this._apiService);

  final AlertsApiService _apiService;

  @override
  Future<List<NotificationModel>> getNotifications({bool? isUnread}) async {
    try {
      final response = await _apiService.getNotifications(isUnread: isUnread);
      final body = _normalizeResponseData(response.data);
      if (body is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response format');
      }

      final isSuccess = body['isSuccess'] as bool? ?? false;
      if (!isSuccess) {
        final message = body['message'] as String? ?? 'Request failed';
        throw ServerException(message);
      }

      final rawData = body['data'];
      if (rawData is! List) {
        return const <NotificationModel>[];
      }

      return rawData
          .whereType<Map<String, dynamic>>()
          .map(NotificationModel.fromJson)
          .toList(growable: false);
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      final response = await _apiService.markAsRead(id);
      final body = _normalizeResponseData(response.data);
      final envelope = ApiResponseModel.fromJsonBool(
        body,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      final response = await _apiService.markAllAsRead();
      final body = _normalizeResponseData(response.data);
      final envelope = ApiResponseModel.fromJsonBool(
        body,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  dynamic _normalizeResponseData(dynamic data) {
    if (data is String) {
      return jsonDecode(data);
    }
    return data;
  }
}
