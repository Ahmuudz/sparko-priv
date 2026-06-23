class TimelineResponse {
  const TimelineResponse({
    required this.tasks,
    this.dailyEvaluation,
  });

  final List<TimelineTask> tasks;
  final DailyEvaluation? dailyEvaluation;

  factory TimelineResponse.fromJson(Map<String, dynamic> json) {
    final tasksRaw = json['tasks'];
    final evaluationRaw = json['dailyEvaluation'];
    return TimelineResponse(
      tasks: tasksRaw is List
          ? tasksRaw
                .whereType<Map<String, dynamic>>()
                .map(TimelineTask.fromJson)
                .toList(growable: false)
          : const <TimelineTask>[],
      dailyEvaluation: evaluationRaw is Map<String, dynamic>
          ? DailyEvaluation.fromJson(evaluationRaw)
          : null,
    );
  }
}

class TimelineTask {
  const TimelineTask({
    required this.id,
    required this.title,
    required this.taskTime,
    required this.status,
    required this.category,
    this.rating,
  });

  final String id;
  final String title;
  final String taskTime;
  final String status;
  final String category;
  final String? rating; // "Excellent", "Good", "NeedsImprovement" or numeric stars

  factory TimelineTask.fromJson(Map<String, dynamic> json) {
    return TimelineTask(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      taskTime: json['taskTime'] as String? ?? '',
      status: json['status'] as String? ?? '',
      category: json['category'] as String? ?? '',
      rating: json['rating']?.toString(),
    );
  }
}

class DailyEvaluation {
  const DailyEvaluation({
    required this.rating,
    required this.generalFeedback,
    required this.supervisorName,
    required this.evaluatorName,
  });

  final String rating; // "Excellent", "Good", "NeedsImprovement"
  final String generalFeedback;
  final String supervisorName;
  final String evaluatorName;

  factory DailyEvaluation.fromJson(Map<String, dynamic> json) {
    return DailyEvaluation(
      rating: json['rating'] as String? ?? '',
      generalFeedback: json['generalFeedback'] as String? ?? '',
      supervisorName: json['supervisorName'] as String? ?? '',
      evaluatorName: json['evaluatorName'] as String? ?? '',
    );
  }
}
