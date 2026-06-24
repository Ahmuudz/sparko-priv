import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class GetTaskDetailsUseCase {
  const GetTaskDetailsUseCase(this._repository);

  final TasksRepository _repository;

  Future<TaskDetailsResponse> call(String taskId) {
    return _repository.getTaskDetails(taskId);
  }
}
