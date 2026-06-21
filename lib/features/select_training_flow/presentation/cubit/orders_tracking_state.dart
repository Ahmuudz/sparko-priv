import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

enum OrdersTrackingStatus { initial, loading, success, error }

class OrdersTrackingState extends Equatable {
  const OrdersTrackingState({
    this.status = OrdersTrackingStatus.initial,
    this.dashboard,
    this.message,
  });

  final OrdersTrackingStatus status;
  final TrainingDashboard? dashboard;
  final String? message;

  OrdersTrackingState copyWith({
    OrdersTrackingStatus? status,
    TrainingDashboard? dashboard,
    String? message,
  }) {
    return OrdersTrackingState(
      status: status ?? this.status,
      dashboard: dashboard ?? this.dashboard,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, dashboard, message];
}
