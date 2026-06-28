import 'package:equatable/equatable.dart';

/// Domain representation of a training program's progress.
class ProgramProgress extends Equatable {
  const ProgramProgress({
    required this.programId,
    required this.programName,
    required this.duration,
    required this.progressPercentage,
  });

  final String programId;
  final String programName;
  final String duration;
  final int progressPercentage;

  @override
  List<Object?> get props => [
        programId,
        programName,
        duration,
        progressPercentage,
      ];
}
