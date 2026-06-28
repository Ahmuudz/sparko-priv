import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';

abstract class AlertsRepository {
  Future<List<NotificationEntity>> getNotifications({bool? isUnread});
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
}
