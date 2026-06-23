import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class GetTasksHistoryDaysUseCase {
  const GetTasksHistoryDaysUseCase(this._repository);

  final TasksRepository _repository;

  Future<List<String>> call(String programId) {
    return _repository.getHistoryDays(programId);
  }
}
