import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/entities/program_progress.dart';

abstract class TasksRepository {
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
  Future<List<ProgramProgress>> getProgramsProgress();
}
