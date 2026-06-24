import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';

enum TaskDetailsStatus {
  initial,
  loading,
  success,
  submitting,
  submitted,
  error,
}

class TaskDetailsState extends Equatable {
  const TaskDetailsState({
    this.status = TaskDetailsStatus.initial,
    this.details,
    this.selectedFiles = const <PlatformFile>[],
    this.notes = '',
    this.errorMessage,
  });

  final TaskDetailsStatus status;
  final TaskDetailsResponse? details;
  final List<PlatformFile> selectedFiles;
  final String notes;
  final String? errorMessage;

  bool get hasSelectedFiles => selectedFiles.isNotEmpty;
  bool get canSubmit =>
      hasSelectedFiles && status != TaskDetailsStatus.submitting;

  TaskDetailsState copyWith({
    TaskDetailsStatus? status,
    TaskDetailsResponse? details,
    List<PlatformFile>? selectedFiles,
    String? notes,
    String? errorMessage,
  }) {
    return TaskDetailsState(
      status: status ?? this.status,
      details: details ?? this.details,
      selectedFiles: selectedFiles ?? this.selectedFiles,
      notes: notes ?? this.notes,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    details,
    selectedFiles.map((file) => '${file.name}:${file.size}').join('|'),
    notes,
    errorMessage,
  ];
}
