import 'package:equatable/equatable.dart';
import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';

enum AlertsStatus { initial, loading, success, error }

class AlertsState extends Equatable {
  const AlertsState({
    this.status = AlertsStatus.initial,
    this.notifications = const [],
    this.errorMessage,
  });

  final AlertsStatus status;
  final List<NotificationEntity> notifications;
  final String? errorMessage;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  AlertsState copyWith({
    AlertsStatus? status,
    List<NotificationEntity>? notifications,
    String? errorMessage,
  }) {
    return AlertsState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, notifications, errorMessage];
}
