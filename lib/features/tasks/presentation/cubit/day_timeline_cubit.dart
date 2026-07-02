import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/tasks/domain/usecases/get_day_timeline_usecase.dart';
import 'day_timeline_state.dart';

class DayTimelineCubit extends Cubit<DayTimelineState> {
  DayTimelineCubit({
    required GetDayTimelineUseCase getTimelineUseCase,
    required String programId,
    required String targetDate,
  })  : _getTimelineUseCase = getTimelineUseCase,
        _programId = programId,
        _targetDate = targetDate,
        super(const DayTimelineState());

  final GetDayTimelineUseCase _getTimelineUseCase;
  final String _programId;
  final String _targetDate;

  Future<void> load() async {
    emit(state.copyWith(status: DayTimelineStatus.loading));
    try {
      final timeline = await _getTimelineUseCase(
        programId: _programId,
        targetDate: _targetDate,
      );
      emit(state.copyWith(
        status: DayTimelineStatus.success,
        timeline: timeline,
      ));
    } on AppException catch (error) {
      emit(state.copyWith(
        status: DayTimelineStatus.error,
        errorMessage: error.message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: DayTimelineStatus.error,
        errorMessage: 'تعذر تحميل خط المهام الزمني.',
      ));
    }
  }
}
