import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/home/domain/usecases/get_home_summary_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required GetHomeSummaryUseCase getHomeSummaryUseCase,
  })  : _getHomeSummaryUseCase = getHomeSummaryUseCase,
        super(const HomeState());

  final GetHomeSummaryUseCase _getHomeSummaryUseCase;

  Future<void> loadHomeSummary() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final summary = await _getHomeSummaryUseCase();
      emit(state.copyWith(
        status: HomeStatus.success,
        summary: summary,
      ));
    } on AppException catch (error) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: error.message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'حدث خطأ غير متوقع أثناء تحميل بيانات الصفحة الرئيسية.',
      ));
    }
  }
}
