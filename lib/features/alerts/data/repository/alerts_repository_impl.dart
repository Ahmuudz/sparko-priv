import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';
import 'package:sparko/features/alerts/domain/repository/alerts_repository.dart';
import 'package:sparko/features/alerts/data/datasource/alerts_remote_data_source.dart';

class AlertsRepositoryImpl implements AlertsRepository {
  const AlertsRepositoryImpl(this._remoteDataSource);

  final AlertsRemoteDataSource _remoteDataSource;

  @override
  Future<List<NotificationEntity>> getNotifications({bool? isUnread}) {
    return _remoteDataSource.getNotifications(isUnread: isUnread);
  }

  @override
  Future<void> markAsRead(String id) {
    return _remoteDataSource.markAsRead(id);
  }

  @override
  Future<void> markAllAsRead() {
    return _remoteDataSource.markAllAsRead();
  }
}
