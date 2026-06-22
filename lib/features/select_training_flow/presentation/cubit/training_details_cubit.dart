import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'training_details_state.dart';

class TrainingDetailsCubit extends Cubit<TrainingDetailsState> {
  TrainingDetailsCubit({
    required String applicationId,
    required GetTrainingAcceptanceDetailsUseCase getDetailsUseCase,
    required CancelTrainingAcceptanceUseCase cancelAcceptanceUseCase,
  }) : _applicationId = applicationId,
       _getDetailsUseCase = getDetailsUseCase,
       _cancelAcceptanceUseCase = cancelAcceptanceUseCase,
       super(const TrainingDetailsState());

  final String _applicationId;
  final GetTrainingAcceptanceDetailsUseCase _getDetailsUseCase;
  final CancelTrainingAcceptanceUseCase _cancelAcceptanceUseCase;

  Future<void> load() async {
    if (_applicationId.isEmpty) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: 'لا يمكن تحميل تفاصيل الطلب بدون رقم الطلب.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(status: TrainingDetailsStatus.loading, clearMessage: true),
    );
    try {
      final details = await _getDetailsUseCase(_applicationId);
      emit(
        state.copyWith(status: TrainingDetailsStatus.success, details: details),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: 'تعذر تحميل تفاصيل الطلب.',
        ),
      );
    }
  }

  Future<void> cancelAcceptance() async {
    if (_applicationId.isEmpty) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: 'لا يمكن إلغاء قبول طلب غير محدد.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: TrainingDetailsStatus.cancelling,
        clearMessage: true,
      ),
    );
    try {
      await _cancelAcceptanceUseCase(_applicationId);
      emit(state.copyWith(status: TrainingDetailsStatus.cancelled));
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: 'تعذر إلغاء القبول.',
        ),
      );
    }
  }
}
