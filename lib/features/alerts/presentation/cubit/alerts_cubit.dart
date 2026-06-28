import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/alerts/domain/usecases/alerts_usecases.dart';
import 'alerts_state.dart';

class AlertsCubit extends Cubit<AlertsState> {
  AlertsCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkNotificationAsReadUseCase markNotificationAsReadUseCase,
    required MarkAllNotificationsAsReadUseCase markAllNotificationsAsReadUseCase,
  })  : _getNotificationsUseCase = getNotificationsUseCase,
        _markNotificationAsReadUseCase = markNotificationAsReadUseCase,
        _markAllNotificationsAsReadUseCase = markAllNotificationsAsReadUseCase,
        super(const AlertsState());

  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationAsReadUseCase _markNotificationAsReadUseCase;
  final MarkAllNotificationsAsReadUseCase _markAllNotificationsAsReadUseCase;

  Future<void> loadNotifications({bool? isUnread}) async {
    emit(state.copyWith(status: AlertsStatus.loading));
    try {
      final notifications = await _getNotificationsUseCase(isUnread: isUnread);
      emit(state.copyWith(
        status: AlertsStatus.success,
        notifications: notifications,
      ));
    } on AppException catch (error) {
      emit(state.copyWith(
        status: AlertsStatus.error,
        errorMessage: error.message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: AlertsStatus.error,
        errorMessage: 'حدث خطأ أثناء تحميل التنبيهات.',
      ));
    }
  }

  Future<void> markAsRead(String id) async {
    final updatedNotifications = state.notifications.map((n) {
      if (n.id == id) {
        return n.copyWith(isRead: true);
      }
      return n;
    }).toList();

    emit(state.copyWith(notifications: updatedNotifications));

    try {
      await _markNotificationAsReadUseCase(id);
    } catch (_) {
      loadNotifications();
    }
  }

  Future<void> markAllAsRead() async {
    final updatedNotifications = state.notifications.map((n) {
      return n.copyWith(isRead: true);
    }).toList();

    emit(state.copyWith(notifications: updatedNotifications));

    try {
      await _markAllNotificationsAsReadUseCase();
    } catch (_) {
      loadNotifications();
    }
  }
}
