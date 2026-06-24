import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/tasks/domain/usecases/get_task_details_usecase.dart';
import 'package:sparko/features/tasks/domain/usecases/submit_task_usecase.dart';
import 'task_details_state.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  TaskDetailsCubit({
    required GetTaskDetailsUseCase getTaskDetailsUseCase,
    required SubmitTaskUseCase submitTaskUseCase,
    required String taskId,
  }) : _getTaskDetailsUseCase = getTaskDetailsUseCase,
       _submitTaskUseCase = submitTaskUseCase,
       _taskId = taskId,
       super(const TaskDetailsState());

  static const List<String> allowedUploadExtensions = <String>[
    'jpg',
    'jpeg',
    'png',
    'pdf',
    'doc',
    'docx',
  ];

  final GetTaskDetailsUseCase _getTaskDetailsUseCase;
  final SubmitTaskUseCase _submitTaskUseCase;
  final String _taskId;

  Future<void> load() async {
    emit(state.copyWith(status: TaskDetailsStatus.loading));
    try {
      final details = await _getTaskDetailsUseCase(_taskId);
      emit(
        state.copyWith(
          status: TaskDetailsStatus.success,
          details: details,
          notes: details.traineeNotes,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TaskDetailsStatus.error,
          errorMessage: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TaskDetailsStatus.error,
          errorMessage: 'تعذر تحميل تفاصيل المهمة.',
        ),
      );
    }
  }

  void updateNotes(String notes) {
    emit(state.copyWith(notes: notes));
  }

  Future<void> pickFiles() async {
    try {
      final result = await FilePicker.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: allowedUploadExtensions,
      );
      if (result == null || result.files.isEmpty) {
        return;
      }
      emit(state.copyWith(selectedFiles: result.files, errorMessage: null));
    } catch (error) {
      emit(state.copyWith(errorMessage: 'فشل اختيار الملف: $error'));
    }
  }

  void clearSelectedFiles() {
    emit(state.copyWith(selectedFiles: const <PlatformFile>[]));
  }

  Future<void> submit() async {
    if (!state.canSubmit) {
      emit(state.copyWith(errorMessage: 'يرجى اختيار ملف قبل الإرسال.'));
      return;
    }

    emit(state.copyWith(status: TaskDetailsStatus.submitting));
    try {
      await _submitTaskUseCase(
        taskId: _taskId,
        notes: state.notes,
        files: state.selectedFiles,
      );
      final details = await _getTaskDetailsUseCase(_taskId);
      emit(
        TaskDetailsState(
          status: TaskDetailsStatus.submitted,
          details: details,
          notes: details.traineeNotes,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TaskDetailsStatus.success,
          errorMessage: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TaskDetailsStatus.success,
          errorMessage: 'تعذر إرسال المهمة.',
        ),
      );
    }
  }
}
