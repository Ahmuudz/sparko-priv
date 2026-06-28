import 'package:equatable/equatable.dart';
import 'package:sparko/features/tasks/domain/entities/program_progress.dart';

enum TasksStatus { initial, loading, success, error }

class TasksState extends Equatable {
  const TasksState({
    this.status = TasksStatus.initial,
    this.programsProgress = const <ProgramProgress>[],
    this.errorMessage,
  });

  final TasksStatus status;
  final List<ProgramProgress> programsProgress;
  final String? errorMessage;

  TasksState copyWith({
    TasksStatus? status,
    List<ProgramProgress>? programsProgress,
    String? errorMessage,
  }) {
    return TasksState(
      status: status ?? this.status,
      programsProgress: programsProgress ?? this.programsProgress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, programsProgress, errorMessage];
}
