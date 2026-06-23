import 'package:retrofit/dio.dart';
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
}

class TasksRemoteDataSourceImpl implements TasksRemoteDataSource {
  const TasksRemoteDataSourceImpl(this._apiService);

  final TasksApiService _apiService;

  @override
  Future<List<String>> getHistoryDays(String programId) async {
    try {
      final response = await _apiService.getHistoryDays(programId);
      final envelope = ApiResponseModel.fromJsonList(
        response.data,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      final data = envelope.data;
      if (data == null) {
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
        response.data,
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
}
