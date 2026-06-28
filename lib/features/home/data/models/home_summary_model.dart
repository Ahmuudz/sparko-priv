import 'package:sparko/features/home/domain/entities/home_summary.dart';

class HomeSummaryModel extends HomeSummary {
  const HomeSummaryModel({
    required super.traineeName,
    required super.photoUrl,
    required super.totalTasks,
    required super.inProgressTasks,
    required super.completedTasks,
    required super.progressPercentage,
    required super.spkId,
    required super.cardStatus,
    required super.opportunityActionRoute,
  });

  factory HomeSummaryModel.fromJson(Map<String, dynamic> json) {
    final rawTotal = json['totalTasks'];
    final rawInProgress = json['inProgressTasks'];
    final rawCompleted = json['completedTasks'];
    final rawProgress = json['progressPercentage'];

    return HomeSummaryModel(
      traineeName: json['traineeName'] as String? ?? '',
      photoUrl: json['photoUrl'] as String? ?? '',
      totalTasks: rawTotal is num ? rawTotal.toInt() : 0,
      inProgressTasks: rawInProgress is num ? rawInProgress.toInt() : 0,
      completedTasks: rawCompleted is num ? rawCompleted.toInt() : 0,
      progressPercentage: rawProgress is num ? rawProgress.toInt() : 0,
      spkId: json['spkId'] as String? ?? '',
      cardStatus: json['cardStatus'] as String? ?? '',
      opportunityActionRoute: json['opportunityActionRoute'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'traineeName': traineeName,
      'photoUrl': photoUrl,
      'totalTasks': totalTasks,
      'inProgressTasks': inProgressTasks,
      'completedTasks': completedTasks,
      'progressPercentage': progressPercentage,
      'spkId': spkId,
      'cardStatus': cardStatus,
      'opportunityActionRoute': opportunityActionRoute,
    };
  }
}
