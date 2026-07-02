import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/repository/training_applications_repository.dart';

class UploadTrainingDocumentUseCase {
  const UploadTrainingDocumentUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<UploadedTrainingDocument> call({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  }) {
    return _repository.uploadDocument(documentType: documentType, file: file);
  }
}

class ValidateTrainingDurationUseCase {
  const ValidateTrainingDurationUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<DurationValidationResult> call({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  }) {
    return _repository.validateDuration(
      programType: programType,
      specialization: specialization,
      requestedDuration: requestedDuration,
    );
  }
}

class GetAvailableProgramsUseCase {
  const GetAvailableProgramsUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<AvailableProgramsPage> call({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page = 1,
    int pageSize = 20,
  }) {
    return _repository.getAvailablePrograms(
      programType: programType,
      specialization: specialization,
      duration: duration,
      search: search,
      page: page,
      pageSize: pageSize,
    );
  }
}

class SubmitTrainingApplicationUseCase {
  const SubmitTrainingApplicationUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<void> call(SubmitTrainingApplicationRequest request) {
    return _repository.submit(request);
  }
}

class CalculatePaymentPriceUseCase {
  const CalculatePaymentPriceUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<PaymentPriceBreakdown> call({
    required String programType,
    required String duration,
    String? couponCode,
  }) {
    return _repository.calculatePrice(
      programType: programType,
      duration: duration,
      couponCode: couponCode,
    );
  }
}

class InitializePaymentUseCase {
  const InitializePaymentUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<PaymentInitializationResult> call({
    required String applicationId,
    required String couponCode,
  }) {
    return _repository.initializePayment(
      applicationId: applicationId,
      couponCode: couponCode,
    );
  }
}

class VerifyPaymentUseCase {
  const VerifyPaymentUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<PaymentVerificationResult> call(String chargeId) {
    return _repository.verifyPayment(chargeId);
  }
}

class GetTrainingDashboardUseCase {
  const GetTrainingDashboardUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<TrainingDashboard> call() {
    return _repository.getDashboard();
  }
}

class GetTrainingAcceptanceDetailsUseCase {
  const GetTrainingAcceptanceDetailsUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<TrainingAcceptanceDetails> call(String applicationId) {
    return _repository.getAcceptanceDetails(applicationId);
  }
}

class CancelTrainingAcceptanceUseCase {
  const CancelTrainingAcceptanceUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<void> call(String applicationId) {
    return _repository.cancelAcceptance(applicationId);
  }
}

class GetDigitalCardUseCase {
  const GetDigitalCardUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<DigitalCard> call() {
    return _repository.getDigitalCard();
  }
}

class UploadDigitalCardPhotoUseCase {
  const UploadDigitalCardPhotoUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<String> call(PlatformFile photo) {
    return _repository.uploadDigitalCardPhoto(photo);
  }
}

class VerifyDigitalCardUseCase {
  const VerifyDigitalCardUseCase(this._repository);

  final TrainingApplicationsRepository _repository;

  Future<DigitalCardVerification> call(String spkId) {
    return _repository.verifyDigitalCard(spkId);
  }
}

