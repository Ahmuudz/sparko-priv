import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sparko/features/profile/presentation/cubit/ticket_details_state.dart';

class TicketDetailsCubit extends Cubit<TicketDetailsState> {
  TicketDetailsCubit({
    required GetSupportTicketDetailsUseCase getSupportTicketDetailsUseCase,
    required String ticketId,
  }) : _getSupportTicketDetailsUseCase = getSupportTicketDetailsUseCase,
       _ticketId = ticketId,
       super(const TicketDetailsState());

  final GetSupportTicketDetailsUseCase _getSupportTicketDetailsUseCase;
  final String _ticketId;

  Future<void> loadTicket() async {
    emit(state.copyWith(status: TicketDetailsStatus.loading));
    try {
      final ticket = await _getSupportTicketDetailsUseCase(_ticketId);
      emit(state.copyWith(status: TicketDetailsStatus.success, ticket: ticket));
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TicketDetailsStatus.failure,
          errorMessage: error.message,
        ),
      );
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: TicketDetailsStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
