import 'package:sparko/features/tasks/domain/entities/program_progress.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class GetProgramsProgressUseCase {
  const GetProgramsProgressUseCase(this._repository);

  final TasksRepository _repository;

  Future<List<ProgramProgress>> call() {
    return _repository.getProgramsProgress();
  }
}
