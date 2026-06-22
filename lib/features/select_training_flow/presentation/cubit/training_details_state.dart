import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

enum TrainingDetailsStatus {
  initial,
  loading,
  success,
  cancelling,
  cancelled,
  error,
}

class TrainingDetailsState extends Equatable {
  const TrainingDetailsState({
    this.status = TrainingDetailsStatus.initial,
    this.details,
    this.message,
  });

  final TrainingDetailsStatus status;
  final TrainingAcceptanceDetails? details;
  final String? message;

  TrainingDetailsState copyWith({
    TrainingDetailsStatus? status,
    TrainingAcceptanceDetails? details,
    String? message,
    bool clearMessage = false,
  }) {
    return TrainingDetailsState(
      status: status ?? this.status,
      details: details ?? this.details,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, details, message];
}
