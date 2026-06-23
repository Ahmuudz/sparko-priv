import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class GetDayTimelineUseCase {
  const GetDayTimelineUseCase(this._repository);

  final TasksRepository _repository;

  Future<TimelineResponse> call({
    required String programId,
    required String targetDate,
  }) {
    return _repository.getTimeline(
      programId: programId,
      targetDate: targetDate,
    );
  }
}
