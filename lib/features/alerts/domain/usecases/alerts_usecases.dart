import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';
import 'package:sparko/features/alerts/domain/repository/alerts_repository.dart';

class GetNotificationsUseCase {
  const GetNotificationsUseCase(this._repository);

  final AlertsRepository _repository;

  Future<List<NotificationEntity>> call({bool? isUnread}) {
    return _repository.getNotifications(isUnread: isUnread);
  }
}

class MarkNotificationAsReadUseCase {
  const MarkNotificationAsReadUseCase(this._repository);

  final AlertsRepository _repository;

  Future<void> call(String id) {
    return _repository.markAsRead(id);
  }
}

class MarkAllNotificationsAsReadUseCase {
  const MarkAllNotificationsAsReadUseCase(this._repository);

  final AlertsRepository _repository;

  Future<void> call() {
    return _repository.markAllAsRead();
  }
}
