import 'package:sparko/features/tasks/data/datasource/tasks_remote_data_source.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  const TasksRepositoryImpl(this._remoteDataSource);

  final TasksRemoteDataSource _remoteDataSource;

  @override
  Future<List<String>> getHistoryDays(String programId) {
    return _remoteDataSource.getHistoryDays(programId);
  }

  @override
  Future<TimelineResponse> getTimeline({
    required String programId,
    required String targetDate,
  }) {
    return _remoteDataSource.getTimeline(
      programId: programId,
      targetDate: targetDate,
    );
  }
}
