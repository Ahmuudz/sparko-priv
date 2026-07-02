import 'package:equatable/equatable.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';

enum TicketDetailsStatus { initial, loading, success, failure }

class TicketDetailsState extends Equatable {
  const TicketDetailsState({
    this.status = TicketDetailsStatus.initial,
    this.ticket,
    this.errorMessage,
  });

  final TicketDetailsStatus status;
  final SupportTicketModel? ticket;
  final String? errorMessage;

  TicketDetailsState copyWith({
    TicketDetailsStatus? status,
    SupportTicketModel? ticket,
    String? errorMessage,
  }) {
    return TicketDetailsState(
      status: status ?? this.status,
      ticket: ticket ?? this.ticket,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, ticket, errorMessage];
}
