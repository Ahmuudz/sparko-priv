import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/tasks/domain/usecases/get_programs_progress_usecase.dart';
import 'tasks_state.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit({
    required GetProgramsProgressUseCase getProgramsProgressUseCase,
  })  : _getProgramsProgressUseCase = getProgramsProgressUseCase,
        super(const TasksState());

  final GetProgramsProgressUseCase _getProgramsProgressUseCase;

  Future<void> loadProgramsProgress() async {
    emit(state.copyWith(status: TasksStatus.loading));
    try {
      final programsProgress = await _getProgramsProgressUseCase();
      emit(TasksState(
        status: TasksStatus.success,
        programsProgress: programsProgress,
      ));
    } on AppException catch (error) {
      final msg = error.message;
      final isEmptyState = msg.contains('لم تنضم') ||
          msg.contains('أي برنامج تدريبي') ||
          msg.toLowerCase().contains('no training program') ||
          msg.toLowerCase().contains('not join');
      if (isEmptyState) {
        emit(TasksState(
          status: TasksStatus.success,
          programsProgress: const [],
          errorMessage: error.message,
        ));
      } else {
        emit(TasksState(
          status: TasksStatus.error,
          errorMessage: error.message,
        ));
      }
    } catch (_) {
      emit(const TasksState(
        status: TasksStatus.error,
        errorMessage: 'حدث خطأ غير متوقع أثناء تحميل تقدم البرامج.',
      ));
    }
  }
}
