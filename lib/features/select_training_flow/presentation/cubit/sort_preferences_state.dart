import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

enum SortPreferencesStatus { initial, submitting, success, error }

class SortPreferencesState extends Equatable {
  const SortPreferencesState({
    required this.draft,
    required this.items,
    this.status = SortPreferencesStatus.initial,
    this.message,
  });

  final TrainingApplicationDraft draft;
  final List<AvailableTrainingProgram> items;
  final SortPreferencesStatus status;
  final String? message;

  SortPreferencesState copyWith({
    List<AvailableTrainingProgram>? items,
    SortPreferencesStatus? status,
    String? message,
    bool clearMessage = false,
  }) {
    return SortPreferencesState(
      draft: draft,
      items: items ?? this.items,
      status: status ?? this.status,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[draft, items, status, message];
}
