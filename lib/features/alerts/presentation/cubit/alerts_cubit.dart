import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/features/alerts/data/services/notifications_realtime_service.dart';
import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';
import 'package:sparko/features/alerts/domain/usecases/alerts_usecases.dart';
import 'alerts_state.dart';

class AlertsCubit extends Cubit<AlertsState> {
  AlertsCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkNotificationAsReadUseCase markNotificationAsReadUseCase,
    required MarkAllNotificationsAsReadUseCase
    markAllNotificationsAsReadUseCase,
    required NotificationsRealtimeService realtimeService,
    required AuthTokenStorage tokenStorage,
  }) : _getNotificationsUseCase = getNotificationsUseCase,
       _markNotificationAsReadUseCase = markNotificationAsReadUseCase,
       _markAllNotificationsAsReadUseCase = markAllNotificationsAsReadUseCase,
       _realtimeService = realtimeService,
       _tokenStorage = tokenStorage,
       super(const AlertsState());

  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationAsReadUseCase _markNotificationAsReadUseCase;
  final MarkAllNotificationsAsReadUseCase _markAllNotificationsAsReadUseCase;
  final NotificationsRealtimeService _realtimeService;
  final AuthTokenStorage _tokenStorage;

  StreamSubscription<NotificationEntity>? _notificationsSubscription;
  bool _isSessionInitialized = false;

  Future<void> initializeForSession() async {
    if (!_tokenStorage.isLoggedIn ||
        (_tokenStorage.accessToken?.isNotEmpty ?? false) == false) {
      return;
    }

    _notificationsSubscription ??= _realtimeService.notifications.listen(
      _onRealtimeNotification,
    );

    if (_isSessionInitialized) {
      return;
    }

    _isSessionInitialized = true;

    try {
      await _realtimeService.start();
    } catch (error) {
      debugPrint('[AlertsCubit] Realtime start failed: $error');
    }

    await loadNotifications();
  }

  Future<void> loadNotifications({bool? isUnread}) async {
    emit(state.copyWith(status: AlertsStatus.loading, clearError: true));
    try {
      final notifications = await _getNotificationsUseCase(isUnread: isUnread);
      emit(
        state.copyWith(
          status: AlertsStatus.success,
          notifications: _sortNotifications(notifications),
          clearError: true,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(status: AlertsStatus.error, errorMessage: error.message),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: AlertsStatus.error,
          errorMessage: 'حدث خطأ أثناء تحميل التنبيهات.',
        ),
      );
    }
  }

  Future<void> markAsRead(String id) async {
    final updatedNotifications = _sortNotifications(
      state.notifications.map((n) {
        if (n.id == id) {
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList(),
    );

    emit(
      state.copyWith(
        status: AlertsStatus.success,
        notifications: updatedNotifications,
        clearError: true,
      ),
    );

    try {
      await _markNotificationAsReadUseCase(id);
    } catch (_) {
      loadNotifications();
    }
  }

  Future<void> markAllAsRead() async {
    final updatedNotifications = _sortNotifications(
      state.notifications.map((n) {
        return n.copyWith(isRead: true);
      }).toList(),
    );

    emit(
      state.copyWith(
        status: AlertsStatus.success,
        notifications: updatedNotifications,
        clearError: true,
      ),
    );

    try {
      await _markAllNotificationsAsReadUseCase();
    } catch (_) {
      loadNotifications();
    }
  }

  Future<void> shutdownSession() async {
    _isSessionInitialized = false;
    await _notificationsSubscription?.cancel();
    _notificationsSubscription = null;
    await _realtimeService.stop();
    if (!isClosed) {
      emit(const AlertsState());
    }
  }

  void _onRealtimeNotification(NotificationEntity notification) {
    final updatedNotifications = _upsertNotification(
      state.notifications,
      notification,
    );
    emit(
      state.copyWith(
        status: AlertsStatus.success,
        notifications: updatedNotifications,
        clearError: true,
      ),
    );
  }

  List<NotificationEntity> _upsertNotification(
    List<NotificationEntity> current,
    NotificationEntity incoming,
  ) {
    final filtered = current.where((item) => item.id != incoming.id).toList();
    filtered.insert(0, incoming);
    return _sortNotifications(filtered);
  }

  List<NotificationEntity> _sortNotifications(
    List<NotificationEntity> notifications,
  ) {
    final sorted = List<NotificationEntity>.from(notifications);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  @override
  Future<void> close() async {
    await _notificationsSubscription?.cancel();
    return super.close();
  }
}
