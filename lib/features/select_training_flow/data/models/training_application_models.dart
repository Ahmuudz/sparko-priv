import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

class UploadedTrainingDocument {
  const UploadedTrainingDocument({
    required this.documentType,
    required this.storageUrl,
    required this.fileName,
    required this.contentType,
    required this.fileSizeBytes,
  });

  final TrainingDocumentType documentType;
  final String storageUrl;
  final String fileName;
  final String contentType;
  final int fileSizeBytes;

  factory UploadedTrainingDocument.fromFile({
    required TrainingDocumentType documentType,
    required PlatformFile file,
    required String storageUrl,
  }) {
    return UploadedTrainingDocument(
      documentType: documentType,
      storageUrl: storageUrl,
      fileName: file.name,
      contentType: _contentTypeFor(file.extension),
      fileSizeBytes: file.size,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'documentType': documentType.value,
      'storageUrl': storageUrl,
      'fileName': fileName,
      'contentType': contentType,
      'fileSizeBytes': fileSizeBytes,
    };
  }

  static String _contentTypeFor(String? extension) {
    switch ((extension ?? '').toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'pdf':
        return 'application/pdf';
      case 'doc':
        return 'application/msword';
      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      default:
        return 'application/octet-stream';
    }
  }
}

class DurationValidationResult {
  const DurationValidationResult({
    required this.requiresAlternative,
    this.suggestedDuration,
    this.availableDurations = const <ProgramDuration>[],
  });

  final bool requiresAlternative;
  final ProgramDuration? suggestedDuration;
  final List<ProgramDuration> availableDurations;

  factory DurationValidationResult.fromJson(Map<String, dynamic> json) {
    final availableRaw = json['availableDurations'];
    return DurationValidationResult(
      requiresAlternative: json['requiresAlternative'] as bool? ?? false,
      suggestedDuration: json['suggestedDuration'] is String
          ? ProgramDuration.fromValue(json['suggestedDuration'] as String)
          : null,
      availableDurations: availableRaw is List
          ? availableRaw
                .whereType<String>()
                .map(ProgramDuration.fromValue)
                .toList(growable: false)
          : const <ProgramDuration>[],
    );
  }
}

class AvailableTrainingProgram {
  const AvailableTrainingProgram({
    required this.id,
    required this.name,
    required this.description,
    required this.accessType,
    required this.targetAudience,
    required this.duration,
    required this.seatsCount,
    required this.enrolledCount,
    required this.branchName,
    required this.status,
  });

  final String id;
  final String name;
  final String description;
  final String accessType;
  final String targetAudience;
  final ProgramDuration duration;
  final int seatsCount;
  final int enrolledCount;
  final String branchName;
  final String status;

  factory AvailableTrainingProgram.fromJson(Map<String, dynamic> json) {
    return AvailableTrainingProgram(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      accessType: json['accessType'] as String? ?? '',
      targetAudience: json['targetAudience'] as String? ?? '',
      duration: ProgramDuration.fromValue(
        json['durationText'] as String? ?? ProgramDuration.oneMonth.value,
      ),
      seatsCount: json['seatsCount'] as int? ?? 0,
      enrolledCount: json['enrolledCount'] as int? ?? 0,
      branchName: json['branchName'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );
  }
}

class AvailableProgramsPage {
  const AvailableProgramsPage({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.totalPages,
  });

  final List<AvailableTrainingProgram> items;
  final int totalCount;
  final int page;
  final int pageSize;
  final int totalPages;

  factory AvailableProgramsPage.fromJson(Map<String, dynamic> json) {
    final itemsRaw = json['items'];
    return AvailableProgramsPage(
      items: itemsRaw is List
          ? itemsRaw
                .whereType<Map<String, dynamic>>()
                .map(AvailableTrainingProgram.fromJson)
                .toList(growable: false)
          : const <AvailableTrainingProgram>[],
      totalCount: json['totalCount'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? 20,
      totalPages: json['totalPages'] as int? ?? 1,
    );
  }
}

class TrainingApplicationDraft {
  const TrainingApplicationDraft({
    required this.programType,
    required this.specialization,
    required this.geographicScope,
    required this.duration,
    required this.documents,
  });

  final TrainingProgramType programType;
  final String specialization;
  final GeographicScope geographicScope;
  final ProgramDuration duration;
  final List<UploadedTrainingDocument> documents;

  TrainingApplicationDraft copyWith({ProgramDuration? duration}) {
    return TrainingApplicationDraft(
      programType: programType,
      specialization: specialization,
      geographicScope: geographicScope,
      duration: duration ?? this.duration,
      documents: documents,
    );
  }
}

class TrainingOpportunitiesArgs {
  const TrainingOpportunitiesArgs({
    required this.draft,
    required this.initialPrograms,
  });

  final TrainingApplicationDraft draft;
  final List<AvailableTrainingProgram> initialPrograms;
}

class SortPreferencesArgs {
  const SortPreferencesArgs({
    required this.draft,
    required this.selectedPrograms,
  });

  final TrainingApplicationDraft draft;
  final List<AvailableTrainingProgram> selectedPrograms;
}

class SelectedTrainingProgram {
  const SelectedTrainingProgram({
    required this.programId,
    required this.priorityRank,
  });

  final String programId;
  final int priorityRank;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'programId': programId,
      'priorityRank': priorityRank,
    };
  }
}

class SubmitTrainingApplicationRequest {
  const SubmitTrainingApplicationRequest({
    required this.draft,
    required this.selectedPrograms,
  });

  final TrainingApplicationDraft draft;
  final List<SelectedTrainingProgram> selectedPrograms;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'programType': draft.programType.value,
      'specialization': draft.specialization,
      'geographicScope': draft.geographicScope.value,
      'duration': draft.duration.value,
      'documents': draft.documents
          .map((document) => document.toJson())
          .toList(),
      'selectedPrograms': selectedPrograms
          .map((program) => program.toJson())
          .toList(),
    };
  }
}

class TrainingDashboard {
  const TrainingDashboard({
    required this.applicationId,
    required this.preferences,
  });

  final String applicationId;
  final List<TrainingPreference> preferences;

  factory TrainingDashboard.fromJson(Map<String, dynamic> json) {
    final preferencesRaw = json['preferences'];
    return TrainingDashboard(
      applicationId: json['applicationId'] as String? ?? '',
      preferences: preferencesRaw is List
          ? preferencesRaw
                .whereType<Map<String, dynamic>>()
                .map(TrainingPreference.fromJson)
                .toList(growable: false)
          : const <TrainingPreference>[],
    );
  }
}

class TrainingPreference {
  const TrainingPreference({
    required this.programId,
    required this.programName,
    required this.organizationName,
    required this.status,
    required this.recommendationNotes,
    required this.rejectionReason,
  });

  final String programId;
  final String programName;
  final String organizationName;
  final PreferenceStatus status;
  final String recommendationNotes;
  final String rejectionReason;

  factory TrainingPreference.fromJson(Map<String, dynamic> json) {
    return TrainingPreference(
      programId: json['programId'] as String? ?? '',
      programName: json['programName'] as String? ?? '',
      organizationName: json['organizationName'] as String? ?? '',
      status: PreferenceStatus.fromValue(json['status'] as String? ?? ''),
      recommendationNotes: json['recommendationNotes'] as String? ?? '',
      rejectionReason: json['rejectionReason'] as String? ?? '',
    );
  }
}
