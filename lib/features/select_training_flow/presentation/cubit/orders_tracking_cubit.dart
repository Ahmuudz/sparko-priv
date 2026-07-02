import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'orders_tracking_state.dart';

class OrdersTrackingCubit extends Cubit<OrdersTrackingState> {
  OrdersTrackingCubit({
    required GetTrainingDashboardUseCase getDashboardUseCase,
  }) : _getDashboardUseCase = getDashboardUseCase,
       super(const OrdersTrackingState());

  final GetTrainingDashboardUseCase _getDashboardUseCase;

  Future<void> loadDashboard() async {
    emit(state.copyWith(status: OrdersTrackingStatus.loading));
    try {
      final dashboard = await _getDashboardUseCase();
      emit(
        state.copyWith(
          status: OrdersTrackingStatus.success,
          dashboard: dashboard,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: OrdersTrackingStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: OrdersTrackingStatus.error,
          message: 'تعذر تحميل حالة الطلبات.',
        ),
      );
    }
  }
}
