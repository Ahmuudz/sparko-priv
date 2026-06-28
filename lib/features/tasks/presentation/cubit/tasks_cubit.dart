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
      emit(state.copyWith(
        status: TasksStatus.success,
        programsProgress: programsProgress,
      ));
    } on AppException catch (error) {
      emit(state.copyWith(
        status: TasksStatus.error,
        errorMessage: error.message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: TasksStatus.error,
        errorMessage: 'حدث خطأ غير متوقع أثناء تحميل تقدم البرامج.',
      ));
    }
  }
}
