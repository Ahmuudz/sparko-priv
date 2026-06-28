import 'package:equatable/equatable.dart';

/// Domain representation of the trainee's home dashboard summary data.
class HomeSummary extends Equatable {
  const HomeSummary({
    required this.traineeName,
    required this.photoUrl,
    required this.totalTasks,
    required this.inProgressTasks,
    required this.completedTasks,
    required this.progressPercentage,
    required this.spkId,
    required this.cardStatus,
    required this.opportunityActionRoute,
  });

  final String traineeName;
  final String photoUrl;
  final int totalTasks;
  final int inProgressTasks;
  final int completedTasks;
  final int progressPercentage;
  final String spkId;
  final String cardStatus;
  final String opportunityActionRoute;

  @override
  List<Object?> get props => [
        traineeName,
        photoUrl,
        totalTasks,
        inProgressTasks,
        completedTasks,
        progressPercentage,
        spkId,
        cardStatus,
        opportunityActionRoute,
      ];
}
