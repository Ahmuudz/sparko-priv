import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_remote_data_source.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/repository/training_applications_repository.dart';

class TrainingApplicationsRepositoryImpl
    implements TrainingApplicationsRepository {
  const TrainingApplicationsRepositoryImpl(this._remoteDataSource);

  final TrainingApplicationsRemoteDataSource _remoteDataSource;

  @override
  Future<UploadedTrainingDocument> uploadDocument({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  }) {
    return _remoteDataSource.uploadDocument(
      documentType: documentType,
      file: file,
    );
  }

  @override
  Future<DurationValidationResult> validateDuration({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  }) {
    return _remoteDataSource.validateDuration(
      programType: programType,
      specialization: specialization,
      requestedDuration: requestedDuration,
    );
  }

  @override
  Future<AvailableProgramsPage> getAvailablePrograms({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page = 1,
    int pageSize = 20,
  }) {
    return _remoteDataSource.getAvailablePrograms(
      programType: programType,
      specialization: specialization,
      duration: duration,
      search: search,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Future<PaymentPriceBreakdown> calculatePrice({
    required String programType,
    required String duration,
    String? couponCode,
  }) {
    return _remoteDataSource.calculatePrice(
      programType: programType,
      duration: duration,
      couponCode: couponCode,
    );
  }

  @override
  Future<void> submit(SubmitTrainingApplicationRequest request) {
    return _remoteDataSource.submit(request);
  }

  @override
  Future<PaymentInitializationResult> initializePayment({
    required String applicationId,
    required String couponCode,
  }) {
    return _remoteDataSource.initializePayment(
      applicationId: applicationId,
      couponCode: couponCode,
    );
  }

  @override
  Future<PaymentVerificationResult> verifyPayment(String chargeId) {
    return _remoteDataSource.verifyPayment(chargeId);
  }

  @override
  Future<TrainingDashboard> getDashboard() {
    return _remoteDataSource.getDashboard();
  }

  @override
  Future<TrainingAcceptanceDetails> getAcceptanceDetails(String applicationId) {
    return _remoteDataSource.getAcceptanceDetails(applicationId);
  }

  @override
  Future<void> cancelAcceptance(String applicationId) {
    return _remoteDataSource.cancelAcceptance(applicationId);
  }

  @override
  Future<DigitalCard> getDigitalCard() {
    return _remoteDataSource.getDigitalCard();
  }

  @override
  Future<String> uploadDigitalCardPhoto(PlatformFile photo) {
    return _remoteDataSource.uploadDigitalCardPhoto(photo);
  }

  @override
  Future<DigitalCardVerification> verifyDigitalCard(String spkId) {
    return _remoteDataSource.verifyDigitalCard(spkId);
  }
}
