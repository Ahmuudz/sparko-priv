class TimelineResponse {
  const TimelineResponse({required this.tasks, this.dailyEvaluation});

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
  final String?
  rating; // "Excellent", "Good", "NeedsImprovement" or numeric stars

  factory TimelineTask.fromJson(Map<String, dynamic> json) {
    return TimelineTask(
      id: json['taskId'] as String? ?? json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      taskTime: json['taskTime'] as String? ?? '',
      status: json['status'] as String? ?? '',
      category: json['category'] as String? ?? '',
      rating: json['evaluation']?.toString() ?? json['rating']?.toString(),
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

class TaskDetailsResponse {
  const TaskDetailsResponse({
    required this.taskId,
    required this.title,
    required this.deliveryTime,
    required this.status,
    required this.traineeNotes,
    required this.attachments,
    this.taskEvaluation,
  });

  final String taskId;
  final String title;
  final String deliveryTime;
  final String status;
  final String traineeNotes;
  final List<TaskAttachment> attachments;
  final String? taskEvaluation;

  bool get isSubmitted => status.toLowerCase() == 'completed';

  factory TaskDetailsResponse.fromJson(Map<String, dynamic> json) {
    final attachmentsRaw = json['attachments'];
    return TaskDetailsResponse(
      taskId: json['taskId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      deliveryTime: json['deliveryTime'] as String? ?? '',
      status: json['status'] as String? ?? '',
      traineeNotes: json['traineeNotes'] as String? ?? '',
      attachments: attachmentsRaw is List
          ? attachmentsRaw
                .whereType<Map<String, dynamic>>()
                .map(TaskAttachment.fromJson)
                .toList(growable: false)
          : const <TaskAttachment>[],
      taskEvaluation: json['taskEvaluation']?.toString(),
    );
  }
}

class TaskAttachment {
  const TaskAttachment({
    required this.fileName,
    required this.fileUrl,
    required this.fileSizeMb,
    required this.fileType,
  });

  final String fileName;
  final String fileUrl;
  final double fileSizeMb;
  final String fileType;

  factory TaskAttachment.fromJson(Map<String, dynamic> json) {
    final rawSize = json['fileSizeMb'];
    return TaskAttachment(
      fileName: json['fileName'] as String? ?? '',
      fileUrl: json['fileUrl'] as String? ?? '',
      fileSizeMb: rawSize is num ? rawSize.toDouble() : 0,
      fileType: json['fileType'] as String? ?? '',
    );
  }
}
