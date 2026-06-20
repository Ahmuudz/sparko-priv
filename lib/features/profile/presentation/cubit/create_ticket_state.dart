import 'package:equatable/equatable.dart';

enum CreateTicketStatus { initial, loading, success, failure }

class CreateTicketState extends Equatable {
  const CreateTicketState({
    this.ticketType = '',
    this.description = '',
    this.attachmentName,
    this.attachmentPath,
    this.status = CreateTicketStatus.initial,
    this.errorMessage,
    this.typeError,
    this.descriptionError,
  });

  final String ticketType;
  final String description;
  final String? attachmentName;
  final String? attachmentPath;
  final CreateTicketStatus status;
  final String? errorMessage;
  final String? typeError;
  final String? descriptionError;

  CreateTicketState copyWith({
    String? ticketType,
    String? description,
    String? attachmentName,
    String? attachmentPath,
    CreateTicketStatus? status,
    String? errorMessage,
    String? typeError,
    String? descriptionError,
  }) {
    return CreateTicketState(
      ticketType: ticketType ?? this.ticketType,
      description: description ?? this.description,
      attachmentName: attachmentName ?? this.attachmentName,
      attachmentPath: attachmentPath ?? this.attachmentPath,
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
        status,
        errorMessage,
        typeError,
        descriptionError,
      ];
}
