import 'package:equatable/equatable.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';

enum SupportTicketsStatus { initial, loading, success, failure }

class SupportTicketsState extends Equatable {
  const SupportTicketsState({
    this.status = SupportTicketsStatus.initial,
    this.tickets = const <SupportTicketModel>[],
    this.errorMessage,
  });

  final SupportTicketsStatus status;
  final List<SupportTicketModel> tickets;
  final String? errorMessage;

  SupportTicketsState copyWith({
    SupportTicketsStatus? status,
    List<SupportTicketModel>? tickets,
    String? errorMessage,
  }) {
    return SupportTicketsState(
      status: status ?? this.status,
      tickets: tickets ?? this.tickets,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, tickets, errorMessage];
}
