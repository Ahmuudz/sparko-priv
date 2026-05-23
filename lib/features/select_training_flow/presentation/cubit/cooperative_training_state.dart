import 'package:equatable/equatable.dart';

class CooperativeTrainingState extends Equatable {
  const CooperativeTrainingState({
    this.selectedSpecialization,
    this.selectedScope,
    this.selectedDurationIndex = 2,
    this.selectedStartDate,
    this.documentOneName,
    this.documentTwoName,
    this.documentThreeName,
  });

  final String? selectedSpecialization;
  final String? selectedScope;
  final int selectedDurationIndex;
  final DateTime? selectedStartDate;
  final String? documentOneName;
  final String? documentTwoName;
  final String? documentThreeName;

  CooperativeTrainingState copyWith({
    String? selectedSpecialization,
    String? selectedScope,
    int? selectedDurationIndex,
    DateTime? selectedStartDate,
    String? documentOneName,
    String? documentTwoName,
    String? documentThreeName,
  }) {
    return CooperativeTrainingState(
      selectedSpecialization:
          selectedSpecialization ?? this.selectedSpecialization,
      selectedScope: selectedScope ?? this.selectedScope,
      selectedDurationIndex:
          selectedDurationIndex ?? this.selectedDurationIndex,
      selectedStartDate: selectedStartDate ?? this.selectedStartDate,
      documentOneName: documentOneName ?? this.documentOneName,
      documentTwoName: documentTwoName ?? this.documentTwoName,
      documentThreeName: documentThreeName ?? this.documentThreeName,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    selectedSpecialization,
    selectedScope,
    selectedDurationIndex,
    selectedStartDate,
    documentOneName,
    documentTwoName,
    documentThreeName,
  ];
}
