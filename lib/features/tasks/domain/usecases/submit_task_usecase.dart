import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';

class SubmitTaskUseCase {
  const SubmitTaskUseCase(this._repository);

  final TasksRepository _repository;

  Future<void> call({
    required String taskId,
    required String notes,
    required List<PlatformFile> files,
  }) {
    return _repository.submitTask(taskId: taskId, notes: notes, files: files);
  }
}
