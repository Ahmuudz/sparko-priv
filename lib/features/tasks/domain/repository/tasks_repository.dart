import 'package:sparko/features/tasks/data/models/timeline_models.dart';

abstract class TasksRepository {
  Future<List<String>> getHistoryDays(String programId);
  Future<TimelineResponse> getTimeline({
    required String programId,
    required String targetDate,
  });
}
