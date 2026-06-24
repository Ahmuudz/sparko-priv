import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_state.dart';

class SupportTicketsCubit extends Cubit<SupportTicketsState> {
  SupportTicketsCubit({
    required GetSupportTicketsUseCase getSupportTicketsUseCase,
  }) : _getSupportTicketsUseCase = getSupportTicketsUseCase,
       super(const SupportTicketsState());

  final GetSupportTicketsUseCase _getSupportTicketsUseCase;

  Future<void> loadTickets() async {
    emit(state.copyWith(status: SupportTicketsStatus.loading));
    try {
      final tickets = await _getSupportTicketsUseCase();
      emit(
        state.copyWith(status: SupportTicketsStatus.success, tickets: tickets),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: SupportTicketsStatus.failure,
          errorMessage: error.message,
        ),
      );
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: SupportTicketsStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
