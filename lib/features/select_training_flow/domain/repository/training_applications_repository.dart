import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

abstract class TrainingApplicationsRepository {
  Future<UploadedTrainingDocument> uploadDocument({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  });

  Future<DurationValidationResult> validateDuration({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  });

  Future<AvailableProgramsPage> getAvailablePrograms({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page,
    int pageSize,
  });

  Future<void> submit(SubmitTrainingApplicationRequest request);

  Future<TrainingDashboard> getDashboard();

  Future<TrainingAcceptanceDetails> getAcceptanceDetails(String applicationId);

  Future<void> cancelAcceptance(String applicationId);
}
