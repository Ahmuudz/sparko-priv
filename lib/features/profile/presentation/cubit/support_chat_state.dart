import 'package:equatable/equatable.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';

enum SupportChatStatus { initial, loading, connected, failure }

class SupportChatState extends Equatable {
  const SupportChatState({
    this.status = SupportChatStatus.initial,
    this.messages = const <ChatMessageModel>[],
    this.isSending = false,
    this.errorMessage,
  });

  final SupportChatStatus status;
  final List<ChatMessageModel> messages;
  final bool isSending;
  final String? errorMessage;

  SupportChatState copyWith({
    SupportChatStatus? status,
    List<ChatMessageModel>? messages,
    bool? isSending,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SupportChatState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, messages, isSending, errorMessage];
}
