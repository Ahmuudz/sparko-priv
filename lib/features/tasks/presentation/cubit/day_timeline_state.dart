import 'package:equatable/equatable.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';

enum DayTimelineStatus { initial, loading, success, error }

class DayTimelineState extends Equatable {
  const DayTimelineState({
    this.status = DayTimelineStatus.initial,
    this.timeline,
    this.errorMessage,
  });

  final DayTimelineStatus status;
  final TimelineResponse? timeline;
  final String? errorMessage;

  DayTimelineState copyWith({
    DayTimelineStatus? status,
    TimelineResponse? timeline,
    String? errorMessage,
  }) {
    return DayTimelineState(
      status: status ?? this.status,
      timeline: timeline ?? this.timeline,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, timeline, errorMessage];
}
