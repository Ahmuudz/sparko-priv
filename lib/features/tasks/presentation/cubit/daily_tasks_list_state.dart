import 'package:equatable/equatable.dart';

enum DailyTasksListStatus { initial, loading, success, error }

class DailyTasksListState extends Equatable {
  const DailyTasksListState({
    this.status = DailyTasksListStatus.initial,
    this.dates = const <String>[],
    this.programName = '',
    this.programId = '',
    this.errorMessage,
  });

  final DailyTasksListStatus status;
  final List<String> dates;
  final String programName;
  final String programId;
  final String? errorMessage;

  DailyTasksListState copyWith({
    DailyTasksListStatus? status,
    List<String>? dates,
    String? programName,
    String? programId,
    String? errorMessage,
  }) {
    return DailyTasksListState(
      status: status ?? this.status,
      dates: dates ?? this.dates,
      programName: programName ?? this.programName,
      programId: programId ?? this.programId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, dates, programName, programId, errorMessage];
}
