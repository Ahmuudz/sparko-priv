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

class TrainingAcceptanceDetails {
  const TrainingAcceptanceDetails({
    required this.applicationId,
    required this.programId,
    required this.programName,
    required this.programType,
    required this.organizationName,
    required this.universityName,
    required this.startDate,
    required this.endDate,
    required this.duration,
    required this.city,
    required this.country,
    required this.trainingLocationLink,
    required this.supervisorName,
    required this.evaluatorName,
  });

  final String applicationId;
  final String programId;
  final String programName;
  final String programType;
  final String organizationName;
  final String universityName;
  final DateTime? startDate;
  final DateTime? endDate;
  final String duration;
  final String city;
  final String country;
  final String trainingLocationLink;
  final String supervisorName;
  final String evaluatorName;

  factory TrainingAcceptanceDetails.fromJson(Map<String, dynamic> json) {
    return TrainingAcceptanceDetails(
      applicationId: json['applicationId'] as String? ?? '',
      programId: json['programId'] as String? ?? '',
      programName: json['programName'] as String? ?? '',
      programType: json['programType'] as String? ?? '',
      organizationName: json['organizationName'] as String? ?? '',
      universityName: json['universityName'] as String? ?? '',
      startDate: _dateFromJson(json['startDate']),
      endDate: _dateFromJson(json['endDate']),
      duration: json['duration'] as String? ?? '',
      city: json['city'] as String? ?? '',
      country: json['country'] as String? ?? '',
      trainingLocationLink: json['trainingLocationLink'] as String? ?? '',
      supervisorName: json['supervisorName'] as String? ?? '',
      evaluatorName: json['evaluatorName'] as String? ?? '',
    );
  }

  String get organizationInitials {
    final cleanName = organizationName.trim();
    if (cleanName.isEmpty) {
      return 'SP';
    }
    final englishLetters = RegExp(
      r'[A-Za-z]+',
    ).allMatches(cleanName).map((match) => match.group(0)!).toList();
    if (englishLetters.isNotEmpty) {
      return englishLetters
          .take(2)
          .map((word) => word.substring(0, 1).toUpperCase())
          .join();
    }
    final words = cleanName
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    return words.take(2).map((word) => word.substring(0, 1)).join();
  }

  String get countryCity {
    if (country.isEmpty) {
      return city;
    }
    if (city.isEmpty) {
      return country;
    }
    return '$country، $city';
  }

  static DateTime? _dateFromJson(Object? value) {
    if (value is! String || value.isEmpty) {
      return null;
    }
    return DateTime.tryParse(value);
  }
}

class TrainingAcceptanceDetailsArgs {
  const TrainingAcceptanceDetailsArgs({
    required this.applicationId,
    this.hasPaid = false,
    this.preferenceData,
  });

  final String applicationId;
  final bool hasPaid;
  final TrainingPreference? preferenceData;
}

class PaymentDetailsArgs {
  const PaymentDetailsArgs({
    required this.applicationId,
    required this.programType,
    required this.duration,
  });

  final String applicationId;
  final String programType;
  final String duration;
}

class PaymentPriceRequest {
  const PaymentPriceRequest({
    required this.programType,
    required this.duration,
    this.couponCode,
  });

  final String programType;
  final String duration;
  final String? couponCode;

  Map<String, dynamic> toJson() {
    final trimmedCoupon = couponCode?.trim();
    return <String, dynamic>{
      'programType': programType,
      'duration': duration,
      if (trimmedCoupon != null && trimmedCoupon.isNotEmpty)
        'couponCode': trimmedCoupon,
    };
  }
}

class PaymentPriceBreakdown {
  const PaymentPriceBreakdown({
    required this.programType,
    required this.duration,
    required this.currency,
    required this.originalPrice,
    required this.discount,
    required this.finalPrice,
  });

  final String programType;
  final String duration;
  final String currency;
  final double originalPrice;
  final double discount;
  final double finalPrice;

  factory PaymentPriceBreakdown.fromJson(Map<String, dynamic> json) {
    return PaymentPriceBreakdown(
      programType: json['programType'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      currency: json['currency'] as String? ?? '',
      originalPrice: _doubleFromJson(json['originalPrice']),
      discount: _doubleFromJson(json['discount']),
      finalPrice: _doubleFromJson(json['finalPrice']),
    );
  }
}

class InitializePaymentRequest {
  const InitializePaymentRequest({
    required this.applicationId,
    required this.couponCode,
  });

  final String applicationId;
  final String couponCode;

  Map<String, dynamic> toJson() {
    final trimmedCoupon = couponCode.trim();
    return <String, dynamic>{
      'applicationId': applicationId,
      if (trimmedCoupon.isNotEmpty) 'couponCode': trimmedCoupon,
    };
  }
}

class PaymentInitializationResult {
  const PaymentInitializationResult({
    required this.invoiceNumber,
    required this.checkoutUrl,
  });

  final String invoiceNumber;
  final String checkoutUrl;

  factory PaymentInitializationResult.fromJson(Map<String, dynamic> json) {
    return PaymentInitializationResult(
      invoiceNumber: json['invoiceNumber'] as String? ?? '',
      checkoutUrl: json['checkoutUrl'] as String? ?? '',
    );
  }
}

class PaymentVerificationResult {
  const PaymentVerificationResult({
    required this.tapChargeId,
    required this.status,
    required this.amount,
    required this.currency,
    required this.invoiceNumber,
    required this.isCaptured,
  });

  final String tapChargeId;
  final String status;
  final double amount;
  final String currency;
  final String invoiceNumber;
  final bool isCaptured;

  factory PaymentVerificationResult.fromJson(Map<String, dynamic> json) {
    return PaymentVerificationResult(
      tapChargeId: json['tapChargeId'] as String? ?? '',
      status: json['status'] as String? ?? '',
      amount: _doubleFromJson(json['amount']),
      currency: json['currency'] as String? ?? '',
      invoiceNumber: json['invoiceNumber'] as String? ?? '',
      isCaptured: json['isCaptured'] as bool? ?? false,
    );
  }
}

double _doubleFromJson(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  if (value is String) {
    return double.tryParse(value) ?? 0;
  }
  return 0;
}
