import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';

enum CreateTicketStatus { initial, loading, success, failure }

class CreateTicketState extends Equatable {
  const CreateTicketState({
    this.ticketType = '',
    this.description = '',
    this.attachmentName,
    this.attachmentPath,
    this.attachment,
    this.status = CreateTicketStatus.initial,
    this.errorMessage,
    this.typeError,
    this.descriptionError,
  });

  final String ticketType;
  final String description;
  final String? attachmentName;
  final String? attachmentPath;
  final PlatformFile? attachment;
  final CreateTicketStatus status;
  final String? errorMessage;
  final String? typeError;
  final String? descriptionError;

  CreateTicketState copyWith({
    String? ticketType,
    String? description,
    String? attachmentName,
    String? attachmentPath,
    PlatformFile? attachment,
    CreateTicketStatus? status,
    String? errorMessage,
    String? typeError,
    String? descriptionError,
    bool clearAttachment = false,
  }) {
    return CreateTicketState(
      ticketType: ticketType ?? this.ticketType,
      description: description ?? this.description,
      attachmentName: clearAttachment
          ? null
          : attachmentName ?? this.attachmentName,
      attachmentPath: clearAttachment
          ? null
          : attachmentPath ?? this.attachmentPath,
      attachment: clearAttachment ? null : attachment ?? this.attachment,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      typeError: typeError,
      descriptionError: descriptionError,
    );
  }

  @override
  List<Object?> get props => [
    ticketType,
    description,
    attachmentName,
    attachmentPath,
    attachment,
    status,
    errorMessage,
    typeError,
    descriptionError,
  ];
}
