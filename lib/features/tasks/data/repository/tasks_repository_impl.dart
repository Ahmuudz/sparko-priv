import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/tasks/data/datasource/tasks_remote_data_source.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/entities/program_progress.dart';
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

  @override
  Future<TaskDetailsResponse> getTaskDetails(String taskId) {
    return _remoteDataSource.getTaskDetails(taskId);
  }

  @override
  Future<void> submitTask({
    required String taskId,
    required String notes,
    required List<PlatformFile> files,
  }) {
    return _remoteDataSource.submitTask(
      taskId: taskId,
      notes: notes,
      files: files,
    );
  }

  @override
  Future<List<ProgramProgress>> getProgramsProgress() {
    return _remoteDataSource.getProgramsProgress();
  }
}
