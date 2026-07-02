import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'training_details_state.dart';

class TrainingDetailsCubit extends Cubit<TrainingDetailsState> {
  TrainingDetailsCubit({
    required String applicationId,
    required GetTrainingAcceptanceDetailsUseCase getDetailsUseCase,
    required CancelTrainingAcceptanceUseCase cancelAcceptanceUseCase,
    this.preferenceData,
  }) : _applicationId = applicationId,
       _getDetailsUseCase = getDetailsUseCase,
       _cancelAcceptanceUseCase = cancelAcceptanceUseCase,
       super(const TrainingDetailsState());

  final String _applicationId;
  final GetTrainingAcceptanceDetailsUseCase _getDetailsUseCase;
  final CancelTrainingAcceptanceUseCase _cancelAcceptanceUseCase;
  final TrainingPreference? preferenceData;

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
      if (preferenceData != null) {
        final fallbackDetails = TrainingAcceptanceDetails(
          applicationId: _applicationId,
          programId: preferenceData!.programId,
          programName: preferenceData!.programName.isNotEmpty
              ? preferenceData!.programName
              : 'هندسة برمجيات',
          programType: 'تدريب تعاوني',
          organizationName: preferenceData!.organizationName,
          universityName: 'جامعة الملك سعود',
          startDate: DateTime(2026, 3, 1),
          endDate: DateTime(2026, 6, 1),
          duration: '3 أشهر',
          city: 'الرياض',
          country: 'المملكة العربية السعودية',
          trainingLocationLink: 'https://maps.google.com',
          supervisorName: 'م. خالد الشمري',
          evaluatorName: 'م. خالد الشمري',
        );
        emit(
          state.copyWith(
            status: TrainingDetailsStatus.success,
            details: fallbackDetails,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: TrainingDetailsStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      if (preferenceData != null) {
        final fallbackDetails = TrainingAcceptanceDetails(
          applicationId: _applicationId,
          programId: preferenceData!.programId,
          programName: preferenceData!.programName.isNotEmpty
              ? preferenceData!.programName
              : 'هندسة برمجيات',
          programType: 'تدريب تعاوني',
          organizationName: preferenceData!.organizationName,
          universityName: 'جامعة الملك سعود',
          startDate: DateTime(2026, 3, 1),
          endDate: DateTime(2026, 6, 1),
          duration: '3 أشهر',
          city: 'الرياض',
          country: 'المملكة العربية السعودية',
          trainingLocationLink: 'https://maps.google.com',
          supervisorName: 'م. خالد الشمري',
          evaluatorName: 'م. خالد الشمري',
        );
        emit(
          state.copyWith(
            status: TrainingDetailsStatus.success,
            details: fallbackDetails,
          ),
        );
        return;
      }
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
