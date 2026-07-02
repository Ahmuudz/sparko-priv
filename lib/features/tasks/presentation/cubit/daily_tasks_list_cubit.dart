import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/tasks/domain/usecases/get_tasks_history_days_usecase.dart';
import 'daily_tasks_list_state.dart';

class DailyTasksListCubit extends Cubit<DailyTasksListState> {
  DailyTasksListCubit({
    required GetTasksHistoryDaysUseCase getHistoryDaysUseCase,
    required GetTrainingDashboardUseCase getDashboardUseCase,
    required GetTrainingAcceptanceDetailsUseCase getAcceptanceDetailsUseCase,
    String? initialProgramName,
  })  : _getHistoryDaysUseCase = getHistoryDaysUseCase,
        _getDashboardUseCase = getDashboardUseCase,
        _getAcceptanceDetailsUseCase = getAcceptanceDetailsUseCase,
        super(DailyTasksListState(programName: initialProgramName ?? ''));

  final GetTasksHistoryDaysUseCase _getHistoryDaysUseCase;
  final GetTrainingDashboardUseCase _getDashboardUseCase;
  final GetTrainingAcceptanceDetailsUseCase _getAcceptanceDetailsUseCase;

  Future<void> load({String? programId}) async {
    emit(state.copyWith(status: DailyTasksListStatus.loading));
    try {
      String resolvedProgramId = programId ?? '';
      String resolvedProgramName = state.programName;

      // If programId is not supplied, fetch active application and training details
      if (resolvedProgramId.isEmpty) {
        final dashboard = await _getDashboardUseCase();
        if (dashboard.applicationId.isNotEmpty) {
          final details = await _getAcceptanceDetailsUseCase(dashboard.applicationId);
          resolvedProgramId = details.programId;
          resolvedProgramName = details.programName;
        }
      }

      if (resolvedProgramId.isEmpty) {
        throw const ServerException('No active program found');
      }

      final dates = await _getHistoryDaysUseCase(resolvedProgramId);

      emit(state.copyWith(
        status: DailyTasksListStatus.success,
        dates: dates,
        programName: resolvedProgramName,
        programId: resolvedProgramId,
      ));
    } on AppException catch (error) {
      emit(state.copyWith(
        status: DailyTasksListStatus.error,
        errorMessage: error.message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: DailyTasksListStatus.error,
        errorMessage: 'تعذر تحميل قائمة الأيام.',
      ));
    }
  }
}
