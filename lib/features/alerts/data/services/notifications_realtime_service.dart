import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/utils/constants.dart';
import 'package:sparko/features/alerts/data/models/notification_model.dart';
import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';

abstract class NotificationsRealtimeService {
  Stream<NotificationEntity> get notifications;

  Future<void> start();

  Future<void> stop();
}

class NotificationsRealtimeServiceImpl implements NotificationsRealtimeService {
  NotificationsRealtimeServiceImpl(this._tokenStorage);

  final AuthTokenStorage _tokenStorage;
  final StreamController<NotificationEntity> _controller =
      StreamController<NotificationEntity>.broadcast();

  HubConnection? _connection;
  bool _isStarting = false;

  @override
  Stream<NotificationEntity> get notifications => _controller.stream;

  String _signalRAccessToken() {
    final token = _tokenStorage.accessToken ?? '';
    const bearerPrefix = 'Bearer ';
    if (token.toLowerCase().startsWith(bearerPrefix.toLowerCase())) {
      return token.substring(bearerPrefix.length).trim();
    }
    return token.trim();
  }

  @override
  Future<void> start() async {
    if (_isStarting) {
      return;
    }

    final existingConnection = _connection;
    if (existingConnection != null &&
        existingConnection.state != HubConnectionState.Disconnected) {
      return;
    }

    final token = _signalRAccessToken();
    if (token.isEmpty) {
      debugPrint('[NotificationsRealtime] Skipping start: no access token');
      return;
    }

    _isStarting = true;
    final connection = HubConnectionBuilder()
        .withUrl(
          '${AppConstants.baseUrl}/hubs/notifications',
          options: HttpConnectionOptions(
            accessTokenFactory: () async => _signalRAccessToken(),
            transport: HttpTransportType.WebSockets,
          ),
        )
        .withAutomaticReconnect()
        .build();

    connection.on('ReceiveNotification', _onReceiveNotification);
    _connection = connection;

    try {
      await connection.start();
      debugPrint('[NotificationsRealtime] SignalR connected');
    } catch (error) {
      if (identical(_connection, connection)) {
        _connection = null;
      }
      debugPrint('[NotificationsRealtime] SignalR start failed: $error');
      rethrow;
    } finally {
      _isStarting = false;
    }
  }

  void _onReceiveNotification(List<Object?>? arguments) {
    if (arguments == null || arguments.isEmpty) {
      debugPrint('[NotificationsRealtime] ReceiveNotification with no payload');
      return;
    }

    try {
      final raw = arguments.first;
      Map<String, dynamic>? json;

      if (raw is Map<String, dynamic>) {
        json = raw;
      } else if (raw is Map) {
        json = Map<String, dynamic>.from(raw);
      } else if (raw is String) {
        json = jsonDecode(raw) as Map<String, dynamic>;
      }

      if (json == null) {
        debugPrint('[NotificationsRealtime] Unsupported payload: $raw');
        return;
      }

      final notification = NotificationModel.fromJson(json);
      _controller.add(notification);
    } catch (error) {
      debugPrint(
        '[NotificationsRealtime] Failed to parse ReceiveNotification: $error',
      );
    }
  }

  @override
  Future<void> stop() async {
    final connection = _connection;
    _connection = null;
    _isStarting = false;

    if (connection == null ||
        connection.state == HubConnectionState.Disconnected) {
      return;
    }

    try {
      await connection.stop();
      debugPrint('[NotificationsRealtime] SignalR stopped');
    } catch (error) {
      debugPrint('[NotificationsRealtime] SignalR stop failed: $error');
    }
  }
}
