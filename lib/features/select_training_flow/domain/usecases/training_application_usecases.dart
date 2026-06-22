import 'package:file_picker/file_picker.dart';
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
