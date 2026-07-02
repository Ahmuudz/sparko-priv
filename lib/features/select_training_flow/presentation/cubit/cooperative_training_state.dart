import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

enum CooperativeTrainingStatus {
  initial,
  uploadingDocument,
  validatingDuration,
  loadingPrograms,
  readyForPrograms,
  error,
}

class CooperativeTrainingState extends Equatable {
  const CooperativeTrainingState({
    this.status = CooperativeTrainingStatus.initial,
    this.selectedSpecialization,
    this.selectedScope,
    this.selectedDuration = ProgramDuration.sixMonths,
    this.selectedStartDate,
    this.documents = const <TrainingDocumentType, UploadedTrainingDocument>{},
    this.availablePrograms = const <AvailableTrainingProgram>[],
    this.durationAlternative,
    this.message,
    this.uploadingDocumentType,
    this.failedDocumentType,
  });

  final CooperativeTrainingStatus status;
  final String? selectedSpecialization;
  final String? selectedScope;
  final ProgramDuration selectedDuration;
  final DateTime? selectedStartDate;
  final Map<TrainingDocumentType, UploadedTrainingDocument> documents;
  final List<AvailableTrainingProgram> availablePrograms;
  final DurationValidationResult? durationAlternative;
  final String? message;
  final TrainingDocumentType? uploadingDocumentType;
  final TrainingDocumentType? failedDocumentType;

  bool get hasRequiredDocuments {
    return TrainingDocumentType.values.every(documents.containsKey);
  }

  int get selectedDurationIndex {
    return ProgramDuration.values.indexOf(selectedDuration);
  }

  String? documentName(TrainingDocumentType documentType) {
    return documents[documentType]?.fileName;
  }

  CooperativeTrainingState copyWith({
    CooperativeTrainingStatus? status,
    String? selectedSpecialization,
    String? selectedScope,
    ProgramDuration? selectedDuration,
    DateTime? selectedStartDate,
    Map<TrainingDocumentType, UploadedTrainingDocument>? documents,
    List<AvailableTrainingProgram>? availablePrograms,
    DurationValidationResult? durationAlternative,
    String? message,
    bool clearDurationAlternative = false,
    bool clearMessage = false,
    TrainingDocumentType? uploadingDocumentType,
    TrainingDocumentType? failedDocumentType,
    bool clearUploadingDocumentType = false,
    bool clearFailedDocumentType = false,
  }) {
    return CooperativeTrainingState(
      status: status ?? this.status,
      selectedSpecialization:
          selectedSpecialization ?? this.selectedSpecialization,
      selectedScope: selectedScope ?? this.selectedScope,
      selectedDuration: selectedDuration ?? this.selectedDuration,
      selectedStartDate: selectedStartDate ?? this.selectedStartDate,
      documents: documents ?? this.documents,
      availablePrograms: availablePrograms ?? this.availablePrograms,
      durationAlternative: clearDurationAlternative
          ? null
          : durationAlternative ?? this.durationAlternative,
      message: clearMessage ? null : message ?? this.message,
      uploadingDocumentType: clearUploadingDocumentType
          ? null
          : uploadingDocumentType ?? this.uploadingDocumentType,
      failedDocumentType: clearFailedDocumentType
          ? null
          : failedDocumentType ?? this.failedDocumentType,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    selectedSpecialization,
    selectedScope,
    selectedDuration,
    selectedStartDate,
    documents,
    availablePrograms,
    durationAlternative,
    message,
    uploadingDocumentType,
    failedDocumentType,
  ];
}
