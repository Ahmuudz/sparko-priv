import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'sort_preferences_state.dart';

class SortPreferencesCubit extends Cubit<SortPreferencesState> {
  SortPreferencesCubit({
    required SortPreferencesArgs args,
    required SubmitTrainingApplicationUseCase submitTrainingApplicationUseCase,
  }) : _submitTrainingApplicationUseCase = submitTrainingApplicationUseCase,
       super(
         SortPreferencesState(draft: args.draft, items: args.selectedPrograms),
       );

  final SubmitTrainingApplicationUseCase _submitTrainingApplicationUseCase;

  void reorder(int oldIndex, int newIndex) {
    final updatedItems = List<AvailableTrainingProgram>.from(state.items);
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final item = updatedItems.removeAt(oldIndex);
    updatedItems.insert(newIndex, item);
    emit(state.copyWith(items: updatedItems));
  }

  Future<void> submit() async {
    emit(
      state.copyWith(
        status: SortPreferencesStatus.submitting,
        clearMessage: true,
      ),
    );
    try {
      final selectedPrograms = <SelectedTrainingProgram>[
        for (int index = 0; index < state.items.length; index++)
          SelectedTrainingProgram(
            programId: state.items[index].id,
            priorityRank: index + 1,
          ),
      ];
      await _submitTrainingApplicationUseCase(
        SubmitTrainingApplicationRequest(
          draft: state.draft,
          selectedPrograms: selectedPrograms,
        ),
      );
      emit(state.copyWith(status: SortPreferencesStatus.success));
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: SortPreferencesStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SortPreferencesStatus.error,
          message: 'تعذر إرسال الرغبات.',
        ),
      );
    }
  }
}
