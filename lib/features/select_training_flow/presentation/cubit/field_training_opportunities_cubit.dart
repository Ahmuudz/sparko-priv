import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'field_training_opportunities_state.dart';

class FieldTrainingOpportunitiesCubit
    extends Cubit<FieldTrainingOpportunitiesState> {
  FieldTrainingOpportunitiesCubit({
    required TrainingOpportunitiesArgs args,
    required GetAvailableProgramsUseCase getAvailableProgramsUseCase,
  }) : _getAvailableProgramsUseCase = getAvailableProgramsUseCase,
       super(
         FieldTrainingOpportunitiesState(
           draft: args.draft,
           programs: args.initialPrograms,
         ),
       );

  final GetAvailableProgramsUseCase _getAvailableProgramsUseCase;

  static const int maxSelectedPrograms = 5;

  void toggleSelection(String programId) {
    final selected = Set<String>.of(state.selectedProgramIds);
    if (selected.contains(programId)) {
      selected.remove(programId);
    } else {
      if (selected.length >= maxSelectedPrograms) {
        emit(state.copyWith(message: 'يمكن اختيار حتى 5 برامج فقط.'));
        return;
      }
      selected.add(programId);
    }
    emit(state.copyWith(selectedProgramIds: selected, clearMessage: true));
  }

  Future<void> search(String query) async {
    emit(
      state.copyWith(
        status: FieldTrainingOpportunitiesStatus.loading,
        clearMessage: true,
      ),
    );
    try {
      final page = await _getAvailableProgramsUseCase(
        programType: state.draft.programType,
        specialization: state.draft.specialization,
        duration: state.draft.duration,
        search: query,
      );
      emit(
        state.copyWith(
          status: FieldTrainingOpportunitiesStatus.success,
          programs: page.items,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: FieldTrainingOpportunitiesStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: FieldTrainingOpportunitiesStatus.error,
          message: 'تعذر تحميل البرامج المتاحة.',
        ),
      );
    }
  }
}
