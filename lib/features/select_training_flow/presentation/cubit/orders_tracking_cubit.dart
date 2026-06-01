import 'package:flutter_bloc/flutter_bloc.dart';

import 'orders_tracking_state.dart';

class OrdersTrackingCubit extends Cubit<OrdersTrackingState> {
  OrdersTrackingCubit() : super(const OrdersTrackingState());

  void selectCard(int index) {
    emit(state.copyWith(selectedCardIndex: index));
  }
}
