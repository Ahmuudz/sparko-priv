import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NotificationEntity extends Equatable {
  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.type,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String type;
  final bool isRead;

  IconData get icon {
    switch (type) {
      case 'USER_APPLICATIONS':
        return Icons.check_circle_outline_rounded;
      case 'USER_EVALUATIONS':
        return Icons.star_outline_rounded;
      case 'USER_TASKS':
        return Icons.assignment_outlined;
      case 'REPORTS':
        return Icons.description_outlined;
      case 'SYSTEM_AND_BILLING':
        return Icons.credit_card_rounded;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  bool get isSuccessStyle {
    return type == 'USER_APPLICATIONS';
  }

  String get relativeTime {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inSeconds < 60) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      return 'قبل ${difference.inMinutes} د';
    } else if (difference.inHours < 24) {
      return 'قبل ${difference.inHours} س';
    } else if (difference.inDays == 1) {
      return 'أمس';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} أيام';
    } else {
      return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
    }
  }

  NotificationEntity copyWith({
    String? id,
    String? title,
    String? body,
    DateTime? createdAt,
    String? type,
    bool? isRead,
  }) {
    return NotificationEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [id, title, body, createdAt, type, isRead];
}
