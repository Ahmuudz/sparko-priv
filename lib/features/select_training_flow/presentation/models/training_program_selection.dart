import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

class TrainingProgramSelection {
  const TrainingProgramSelection({
    required this.title,
    required this.programType,
  });

  final String title;
  final TrainingProgramType programType;
}
