import 'package:equatable/equatable.dart';

/// Represents a single chat message in the support live chat.
class ChatMessageModel extends Equatable {
  const ChatMessageModel({
    required this.id,
    required this.senderId,
    required this.senderType,
    required this.messageText,
    required this.sentAt,
    this.isRead = false,
  });

  final String id;
  final String senderId;
  final String senderType;
  final String messageText;
  final DateTime sentAt;
  final bool isRead;

  /// Whether this message was sent by the user (as opposed to an admin).
  bool get isUser => senderType.toLowerCase() == 'user';

  bool isSentBy(String userId) {
    return senderId.isNotEmpty && senderId == userId;
  }

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id']?.toString() ?? '',
      senderId: json['senderId']?.toString() ?? '',
      senderType: json['senderType']?.toString() ?? 'User',
      messageText: json['messageText']?.toString() ?? '',
      sentAt:
          DateTime.tryParse(json['sentAt']?.toString() ?? '') ?? DateTime.now(),
      isRead: json['isRead'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [
    id,
    senderId,
    senderType,
    messageText,
    sentAt,
    isRead,
  ];
}
