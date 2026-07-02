import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/tasks/data/datasource/tasks_api_service.dart';
import 'package:http_parser/http_parser.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';

import 'package:sparko/features/tasks/data/models/program_progress_model.dart';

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
  Future<List<ProgramProgressModel>> getProgramsProgress();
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

  String _safeFilename(String filename) {
    final dotIndex = filename.lastIndexOf('.');
    if (dotIndex != -1) {
      final ext = filename.substring(dotIndex).toLowerCase();
      if (ext == '.jpeg' || ext == '.heic') {
        return '${filename.substring(0, dotIndex)}.jpg';
      }
      return '${filename.substring(0, dotIndex)}$ext';
    }
    return filename;
  }

  MediaType? _getMediaType(String filename) {
    final name = filename.toLowerCase();
    if (name.endsWith('.png')) {
      return MediaType('image', 'png');
    }
    if (name.endsWith('.jpg') || name.endsWith('.jpeg') || name.endsWith('.heic')) {
      return MediaType('image', 'jpeg');
    }
    if (name.endsWith('.gif')) {
      return MediaType('image', 'gif');
    }
    if (name.endsWith('.pdf')) {
      return MediaType('application', 'pdf');
    }
    if (name.endsWith('.doc')) {
      return MediaType('application', 'msword');
    }
    if (name.endsWith('.docx')) {
      return MediaType('application', 'vnd.openxmlformats-officedocument.wordprocessingml.document');
    }
    return null;
  }

  MultipartFile _multipartFile(PlatformFile file) {
    final path = file.path;
    final filename = _safeFilename(file.name);
    final mediaType = _getMediaType(filename);
    if (path != null && path.isNotEmpty) {
      return MultipartFile.fromFileSync(
        path,
        filename: filename,
        contentType: mediaType,
      );
    }
    final bytes = file.bytes;
    if (bytes != null) {
      return MultipartFile.fromBytes(
        bytes,
        filename: filename,
        contentType: mediaType,
      );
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

  @override
  Future<List<ProgramProgressModel>> getProgramsProgress() async {
    try {
      final response = await _apiService.getProgramsProgress();
      final body = _normalizeResponseData(response.data);
      if (body is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response format');
      }

      final isSuccess = body['isSuccess'] as bool? ?? false;
      if (!isSuccess) {
        final errors = _parseErrors(body['errors']);
        final message = body['message'] as String? ?? '';
        final detail = errors.isNotEmpty ? errors.join('\n') : message;
        throw ServerException(detail.isNotEmpty ? detail : 'Request failed');
      }

      final rawData = body['data'];
      if (rawData is! List) {
        return const <ProgramProgressModel>[];
      }

      return rawData
          .whereType<Map<String, dynamic>>()
          .map(ProgramProgressModel.fromJson)
          .toList(growable: false);
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) throw mappedError;
      rethrow;
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  List<String> _parseErrors(dynamic raw) {
    if (raw == null) return <String>[];
    if (raw is List) {
      return raw.map((item) {
        if (item is Map) {
          final field = item['field'];
          final messages = item['messages'];
          if (messages is List && messages.isNotEmpty) {
            final details = messages.map((m) => m.toString()).join('\n');
            if (field is String && field.isNotEmpty) {
              return '$field: $details';
            }
            return details;
          }
        }
        return item.toString();
      }).toList(growable: false);
    }
    return <String>[];
  }
}
