import 'package:sparko/features/tasks/domain/entities/program_progress.dart';

class ProgramProgressModel extends ProgramProgress {
  const ProgramProgressModel({
    required super.programId,
    required super.programName,
    required super.duration,
    required super.progressPercentage,
  });

  factory ProgramProgressModel.fromJson(Map<String, dynamic> json) {
    final rawProgress = json['progressPercentage'];
    final int progress = rawProgress is num ? rawProgress.toInt() : 0;

    return ProgramProgressModel(
      programId: json['programId'] as String? ?? '',
      programName: json['programName'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      progressPercentage: progress,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'programId': programId,
      'programName': programName,
      'duration': duration,
      'progressPercentage': progressPercentage,
    };
  }
}
