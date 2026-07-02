import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/utils/constants.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_state.dart';

class SupportChatCubit extends Cubit<SupportChatState> {
  SupportChatCubit({
    required GetChatHistoryUseCase getChatHistoryUseCase,
    required SendChatMessageUseCase sendChatMessageUseCase,
    required AuthTokenStorage tokenStorage,
  }) : _getChatHistoryUseCase = getChatHistoryUseCase,
       _sendChatMessageUseCase = sendChatMessageUseCase,
       _tokenStorage = tokenStorage,
       super(const SupportChatState());

  final GetChatHistoryUseCase _getChatHistoryUseCase;
  final SendChatMessageUseCase _sendChatMessageUseCase;
  final AuthTokenStorage _tokenStorage;

  HubConnection? _hubConnection;
  String? _roomId;
  int _connectionGeneration = 0;

  String? get roomId => _roomId;

  String _signalRAccessToken() {
    final token = _tokenStorage.accessToken ?? '';
    const bearerPrefix = 'Bearer ';
    if (token.toLowerCase().startsWith(bearerPrefix.toLowerCase())) {
      return token.substring(bearerPrefix.length).trim();
    }
    return token.trim();
  }

  /// Extracts the user ID from the JWT access token payload.
  String? _extractUserIdFromToken() {
    final token = _signalRAccessToken();
    if (token.isEmpty) {
      debugPrint('[SupportChat] ❌ No access token found');
      return null;
    }

    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        debugPrint(
          '[SupportChat] ❌ Invalid JWT format (${parts.length} parts)',
        );
        return null;
      }

      // Decode the JWT payload (base64url → JSON)
      String payload = parts[1];
      // Pad to a multiple of 4
      final remainder = payload.length % 4;
      if (remainder != 0) {
        payload = payload.padRight(payload.length + (4 - remainder), '=');
      }
      final decoded = utf8.decode(base64Url.decode(payload));
      final Map<String, dynamic> claims =
          jsonDecode(decoded) as Map<String, dynamic>;

      debugPrint('[SupportChat] 🔑 JWT claims keys: ${claims.keys.toList()}');

      // Try common claim names for user ID
      final userId =
          (claims['sub'] ??
                  claims['nameid'] ??
                  claims['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier'] ??
                  claims['uid'] ??
                  claims['userId'] ??
                  claims['id'])
              ?.toString();

      debugPrint('[SupportChat] 👤 Extracted userId (roomId): $userId');
      return userId;
    } catch (e) {
      debugPrint('[SupportChat] ❌ Error decoding JWT: $e');
      return null;
    }
  }

  /// Initializes the chat: loads history, connects to SignalR, joins room.
  Future<void> initialize() async {
    debugPrint('[SupportChat] ▶ initialize() called');
    final generation = ++_connectionGeneration;

    await _leaveAndStop(roomId: _roomId);
    if (_isStale(generation)) return;
    _roomId = null;

    final roomId = _extractUserIdFromToken();
    if (roomId == null || roomId.isEmpty) {
      debugPrint('[SupportChat] ❌ Could not extract roomId from token');
      emit(
        state.copyWith(
          status: SupportChatStatus.failure,
          errorMessage: 'Unable to determine user ID',
        ),
      );
      return;
    }

    _roomId = roomId;

    emit(state.copyWith(status: SupportChatStatus.loading, clearError: true));

    // 1. Load chat history
    try {
      debugPrint('[SupportChat] 📥 Loading chat history for room: $roomId ...');
      final history = await _getChatHistoryUseCase(roomId);
      if (_isStale(generation)) return;
      debugPrint(
        '[SupportChat] ✅ Loaded ${history.length} messages from history',
      );
      emit(state.copyWith(messages: history));
    } on AppException catch (e) {
      if (_isStale(generation)) return;
      debugPrint(
        '[SupportChat] ❌ History load failed (AppException): ${e.message}',
      );
      emit(
        state.copyWith(
          status: SupportChatStatus.failure,
          errorMessage: e.message,
        ),
      );
      return;
    } catch (e) {
      if (_isStale(generation)) return;
      debugPrint('[SupportChat] ❌ History load failed: $e');
      emit(
        state.copyWith(
          status: SupportChatStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return;
    }

    // 2. Open SignalR connection
    try {
      debugPrint('[SupportChat] 🔌 Connecting to SignalR hub...');
      await _connectToHub(roomId, generation);
      if (_isStale(generation)) return;
      debugPrint('[SupportChat] ✅ SignalR connected & joined room: $roomId');
      emit(state.copyWith(status: SupportChatStatus.connected));
    } catch (e) {
      if (_isStale(generation)) return;
      final errorMessage = e is AppException
          ? e.message
          : 'Failed to connect to chat: $e';
      debugPrint('[SupportChat] ❌ SignalR connection failed: $errorMessage');
      emit(
        state.copyWith(
          status: SupportChatStatus.failure,
          errorMessage: errorMessage,
        ),
      );
    }
  }

  Future<void> _connectToHub(String roomId, int generation) async {
    final token = _signalRAccessToken();
    final hubUrl = '${AppConstants.baseUrl}/hubs/support-chat';

    debugPrint('[SupportChat] 🌐 Hub URL: $hubUrl');
    debugPrint(
      '[SupportChat] 🔐 SignalR JWT token available: ${token.isNotEmpty}',
    );

    final connection = HubConnectionBuilder()
        .withUrl(
          hubUrl,
          options: HttpConnectionOptions(
            accessTokenFactory: () async => _signalRAccessToken(),
            transport: HttpTransportType.WebSockets,
          ),
        )
        .withAutomaticReconnect()
        .build();

    _hubConnection = connection;
    connection.on('ReceiveNewMessage', _onReceiveNewMessage);
    connection.onreconnected(({String? connectionId}) {
      unawaited(_rejoinRoomAfterReconnect());
    });

    try {
      await connection.start();
    } catch (e) {
      await _leaveAndStop(connection: connection);
      if (_isNotFoundError(e)) {
        throw const ServerException(
          'Support chat realtime hub returned 404 at /hubs/support-chat. '
          'The REST chat APIs are reachable, but the SignalR hub route is not mapped or reachable on the backend host.',
        );
      }
      rethrow;
    }
    debugPrint('[SupportChat] ✅ SignalR connection started');

    if (_isStale(generation)) {
      await _leaveAndStop(connection: connection, roomId: roomId);
      return;
    }

    // Join the chat room
    await connection.invoke('JoinChatRoom', args: <Object>[roomId]);
    debugPrint('[SupportChat] ✅ JoinChatRoom invoked with roomId: $roomId');
  }

  bool _isNotFoundError(Object error) {
    final message = error.toString().toLowerCase();
    return message.contains('404') || message.contains('not found');
  }

  Future<void> _rejoinRoomAfterReconnect() async {
    final connection = _hubConnection;
    final roomId = _roomId;
    if (connection == null || roomId == null || roomId.isEmpty) {
      return;
    }

    try {
      await connection.invoke('JoinChatRoom', args: <Object>[roomId]);
      debugPrint('[SupportChat] ✅ Rejoined room after reconnect: $roomId');
    } catch (e) {
      debugPrint('[SupportChat] ⚠️ Rejoin after reconnect failed: $e');
    }
  }

  void _onReceiveNewMessage(List<Object?>? arguments) {
    debugPrint(
      '[SupportChat] 📨 ReceiveNewMessage fired! args count: ${arguments?.length ?? 0}',
    );

    if (arguments == null || arguments.isEmpty) {
      debugPrint('[SupportChat] ⚠️ ReceiveNewMessage: empty arguments');
      return;
    }

    try {
      final raw = arguments[0];
      debugPrint('[SupportChat] 📨 Raw message type: ${raw.runtimeType}');
      debugPrint('[SupportChat] 📨 Raw message data: $raw');

      Map<String, dynamic>? messageJson;

      if (raw is Map<String, dynamic>) {
        messageJson = raw;
      } else if (raw is Map) {
        messageJson = Map<String, dynamic>.from(raw);
      } else if (raw is String) {
        messageJson = jsonDecode(raw) as Map<String, dynamic>;
      }

      if (messageJson == null) {
        debugPrint('[SupportChat] ⚠️ Could not parse message to Map');
        return;
      }

      debugPrint('[SupportChat] 📨 Parsed message: $messageJson');

      final message = ChatMessageModel.fromJson(messageJson);
      debugPrint(
        '[SupportChat] ✅ New message: "${message.messageText}" from ${message.senderType} (id: ${message.id})',
      );

      // Avoid duplicates when the backend supplies a stable message id.
      final hasDuplicateId =
          message.id.isNotEmpty &&
          state.messages.any((item) => item.id == message.id);
      if (hasDuplicateId) {
        debugPrint(
          '[SupportChat] ⚠️ Duplicate message (id: ${message.id}), skipping',
        );
        return;
      }

      final updated = List<ChatMessageModel>.from(state.messages)..add(message);
      emit(state.copyWith(messages: updated));
      debugPrint(
        '[SupportChat] ✅ Message added to UI. Total messages: ${updated.length}',
      );
    } catch (e) {
      debugPrint('[SupportChat] ❌ Error parsing ReceiveNewMessage: $e');
    }
  }

  /// Sends a message via REST API. The message will arrive back through SignalR.
  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _roomId == null) {
      debugPrint('[SupportChat] ⚠️ sendMessage: empty text or null roomId');
      return;
    }

    debugPrint(
      '[SupportChat] 📤 Sending message: "$trimmed" to room: $_roomId',
    );
    emit(state.copyWith(isSending: true, clearError: true));

    try {
      await _sendChatMessageUseCase(roomId: _roomId!, messageText: trimmed);
      debugPrint('[SupportChat] ✅ Message sent successfully via REST API');
      debugPrint(
        '[SupportChat] ⏳ Waiting for SignalR ReceiveNewMessage to display it...',
      );
      emit(state.copyWith(isSending: false));
    } on AppException catch (e) {
      debugPrint('[SupportChat] ❌ Send failed (AppException): ${e.message}');
      emit(state.copyWith(isSending: false, errorMessage: e.message));
    } catch (e) {
      debugPrint('[SupportChat] ❌ Send failed: $e');
      emit(state.copyWith(isSending: false, errorMessage: e.toString()));
    }
  }

  Future<void> disconnect() async {
    debugPrint('[SupportChat] 🔴 disconnect() called');
    final generation = ++_connectionGeneration;
    final roomId = _roomId;
    await _leaveAndStop(roomId: roomId);
    if (_isStale(generation)) return;
    _roomId = null;
    if (!isClosed) {
      emit(
        state.copyWith(
          status: SupportChatStatus.initial,
          isSending: false,
          clearError: true,
        ),
      );
    }
  }

  Future<void> _leaveAndStop({
    HubConnection? connection,
    String? roomId,
  }) async {
    final hubConnection = connection ?? _hubConnection;
    if (hubConnection == null) {
      return;
    }

    final effectiveRoomId = roomId;
    if (effectiveRoomId != null &&
        effectiveRoomId.isNotEmpty &&
        hubConnection.state == HubConnectionState.Connected) {
      try {
        await hubConnection.invoke(
          'LeaveChatRoom',
          args: <Object>[effectiveRoomId],
        );
        debugPrint('[SupportChat] ✅ LeaveChatRoom invoked');
      } catch (e) {
        debugPrint('[SupportChat] ⚠️ LeaveChatRoom failed: $e');
      }
    }

    if (hubConnection.state != HubConnectionState.Disconnected) {
      try {
        await hubConnection.stop();
        debugPrint('[SupportChat] ✅ SignalR connection stopped');
      } catch (e) {
        debugPrint('[SupportChat] ⚠️ SignalR stop failed: $e');
      }
    }

    if (identical(_hubConnection, hubConnection)) {
      _hubConnection = null;
    }
  }

  bool _isStale(int generation) {
    return isClosed || generation != _connectionGeneration;
  }

  @override
  Future<void> close() async {
    debugPrint('[SupportChat] 🔴 close() called — cleaning up...');
    _connectionGeneration++;
    await _leaveAndStop(roomId: _roomId);
    _roomId = null;
    return super.close();
  }
}
