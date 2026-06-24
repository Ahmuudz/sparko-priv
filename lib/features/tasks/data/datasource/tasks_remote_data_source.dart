import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/tasks/data/datasource/tasks_api_service.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';

abstract class TasksRemoteDataSource {
  Future<List<String>> getHistoryDays(String programId);
  Future<TimelineResponse> getTimeline({
    required String programId,
    required String targetDate,
  });
  Future<TaskDetailsResponse> getTaskDetails(String taskId);
  Future<void> submitTask({
    required String taskId,
    required String notes,
    required List<PlatformFile> files,
  });
}

class TasksRemoteDataSourceImpl implements TasksRemoteDataSource {
  const TasksRemoteDataSourceImpl(this._apiService);

  final TasksApiService _apiService;

  @override
  Future<List<String>> getHistoryDays(String programId) async {
    try {
      final response = await _apiService.getHistoryDays(programId);
      final data = _historyDaysFromResponse(
        _normalizeResponseData(response.data),
      );
      if (data.isEmpty) {
        throw const ServerException('Empty tasks history payload');
      }
      return data;
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  @override
  Future<TimelineResponse> getTimeline({
    required String programId,
    required String targetDate,
  }) async {
    try {
      final response = await _apiService.getTimeline(programId, targetDate);
      final envelope = ApiResponseModel.fromJsonMap(
        _normalizeResponseData(response.data),
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      final data = envelope.data;
      if (data == null) {
        throw const ServerException('Empty timeline payload');
      }
      return TimelineResponse.fromJson(data);
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  @override
  Future<TaskDetailsResponse> getTaskDetails(String taskId) async {
    try {
      final response = await _apiService.getTaskDetails(taskId);
      final envelope = ApiResponseModel.fromJsonMap(
        _normalizeResponseData(response.data),
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      final data = envelope.data;
      if (data == null) {
        throw const ServerException('Empty task details payload');
      }
      return TaskDetailsResponse.fromJson(data);
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) throw mappedError;
      rethrow;
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  @override
  Future<void> submitTask({
    required String taskId,
    required String notes,
    required List<PlatformFile> files,
  }) async {
    try {
      final multipartFiles = files.map(_multipartFile).toList(growable: false);
      final response = await _apiService.submitTask(
        taskId: taskId,
        notes: notes,
        files: multipartFiles,
      );
      final envelope = ApiResponseModel.fromJsonBool(
        _normalizeResponseData(response.data),
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) throw mappedError;
      rethrow;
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

  MultipartFile _multipartFile(PlatformFile file) {
    final path = file.path;
    if (path != null && path.isNotEmpty) {
      return MultipartFile.fromFileSync(path, filename: file.name);
    }
    final bytes = file.bytes;
    if (bytes != null) {
      return MultipartFile.fromBytes(bytes, filename: file.name);
    }
    throw const ServerException('Unable to read selected file');
  }

  List<String> _historyDaysFromResponse(dynamic responseBody) {
    if (responseBody is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format');
    }
    final envelope = ApiResponseModel<List<String>>(
      isSuccess: responseBody['isSuccess'] as bool? ?? false,
      message: responseBody['message'] as String? ?? '',
      data: null,
      errors: const <String>[],
      statusCode: responseBody['statusCode'] as int? ?? 0,
    );
    envelope.ensureSuccess();

    final rawData = responseBody['data'];
    if (rawData is! List) {
      return const <String>[];
    }
    return rawData
        .map((item) {
          if (item is Map<String, dynamic>) {
            return item['date']?.toString() ?? '';
          }
          return item.toString();
        })
        .where((date) => date.isNotEmpty)
        .toList(growable: false);
  }
}
