import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

enum FieldTrainingOpportunitiesStatus { initial, loading, success, error }

class FieldTrainingOpportunitiesState extends Equatable {
  const FieldTrainingOpportunitiesState({
    required this.draft,
    this.status = FieldTrainingOpportunitiesStatus.success,
    this.programs = const <AvailableTrainingProgram>[],
    this.selectedProgramIds = const <String>{},
    this.message,
  });

  final TrainingApplicationDraft draft;
  final FieldTrainingOpportunitiesStatus status;
  final List<AvailableTrainingProgram> programs;
  final Set<String> selectedProgramIds;
  final String? message;

  List<AvailableTrainingProgram> get selectedPrograms {
    return programs
        .where((program) => selectedProgramIds.contains(program.id))
        .toList(growable: false);
  }

  FieldTrainingOpportunitiesState copyWith({
    FieldTrainingOpportunitiesStatus? status,
    List<AvailableTrainingProgram>? programs,
    Set<String>? selectedProgramIds,
    String? message,
    bool clearMessage = false,
  }) {
    return FieldTrainingOpportunitiesState(
      draft: draft,
      status: status ?? this.status,
      programs: programs ?? this.programs,
      selectedProgramIds: selectedProgramIds ?? this.selectedProgramIds,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    draft,
    status,
    programs,
    selectedProgramIds,
    message,
  ];
}
