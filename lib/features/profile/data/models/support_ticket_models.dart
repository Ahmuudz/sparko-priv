import 'package:sparko/generated/l10n.dart';

class SupportTicketModel {
  const SupportTicketModel({
    required this.id,
    required this.type,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.attachments,
    required this.response,
  });

  final String id;
  final String type;
  final String description;
  final String status;
  final String createdAt;
  final List<SupportTicketAttachmentModel> attachments;
  final String response;

  bool get isActive {
    final normalized = status.toLowerCase();
    return normalized == 'active' ||
        normalized == 'open' ||
        normalized == 'pending' ||
        normalized == 'inprogress' ||
        normalized == 'in_progress';
  }

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) {
    final attachmentsRaw = json['attachments'] ?? json['Attachments'];
    return SupportTicketModel(
      id: _stringValue(json, const ['id', 'ticketId', 'Ticketid', 'TicketId']),
      type: _stringValue(json, const ['type', 'Type', 'ticketType']),
      description: _stringValue(json, const ['description', 'Description']),
      status: _stringValue(json, const ['status', 'Status']),
      createdAt: _stringValue(json, const [
        'createdAt',
        'createdOn',
        'date',
        'ticketDate',
        'TicketDate',
      ]),
      attachments: attachmentsRaw is List
          ? attachmentsRaw
                .whereType<Map<String, dynamic>>()
                .map(SupportTicketAttachmentModel.fromJson)
                .toList(growable: false)
          : const <SupportTicketAttachmentModel>[],
      response: _stringValue(json, const [
        'response',
        'reply',
        'adminResponse',
        'ticketResponse',
      ]),
    );
  }

  String displayType(S strings) {
    switch (type) {
      case '1':
      case 'HelpRequest':
        return strings.supportTicketNeedHelpTitle;
      case '2':
      case 'DataUpdate':
        return strings.supportTicketEditDataTitle;
      default:
        return type;
    }
  }

  String displayStatus(S strings) {
    if (status.isEmpty) {
      return isActive
          ? strings.ticketStatusActive
          : strings.ticketStatusExpired;
    }
    return isActive ? strings.ticketStatusActive : strings.ticketStatusExpired;
  }

  String get displayDate {
    final value = createdAt.trim();
    if (value.length >= 10 && value.contains('-')) {
      final datePart = value.substring(0, 10);
      final parts = datePart.split('-');
      if (parts.length == 3) {
        return '${parts[2]}/${parts[1]}/${parts[0]}';
      }
    }
    return value;
  }

  static String _stringValue(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value != null) {
        return value.toString();
      }
    }
    return '';
  }
}

class SupportTicketAttachmentModel {
  const SupportTicketAttachmentModel({
    required this.name,
    required this.url,
    required this.size,
  });

  final String name;
  final String url;
  final String size;

  factory SupportTicketAttachmentModel.fromJson(Map<String, dynamic> json) {
    return SupportTicketAttachmentModel(
      name: _stringValue(json, const ['name', 'fileName', 'FileName']),
      url: _stringValue(json, const ['url', 'fileUrl', 'FileUrl']),
      size: _formatSize(json['size'] ?? json['fileSize'] ?? json['fileSizeMb']),
    );
  }

  Map<String, String> toDetailsMap() {
    return <String, String>{'name': name, 'size': size, 'url': url};
  }

  static String _stringValue(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value != null) {
        return value.toString();
      }
    }
    return '';
  }

  static String _formatSize(dynamic rawSize) {
    if (rawSize is num) {
      return '${rawSize.toStringAsFixed(rawSize % 1 == 0 ? 0 : 1)} MB';
    }
    return rawSize?.toString() ?? '';
  }
}
