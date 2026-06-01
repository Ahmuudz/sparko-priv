import 'package:equatable/equatable.dart';

const Object _noSelectionChange = Object();

class OrdersTrackingState extends Equatable {
  const OrdersTrackingState({this.selectedCardIndex});

  final int? selectedCardIndex;

  OrdersTrackingState copyWith({
    Object? selectedCardIndex = _noSelectionChange,
  }) {
    return OrdersTrackingState(
      selectedCardIndex: identical(selectedCardIndex, _noSelectionChange)
          ? this.selectedCardIndex
          : selectedCardIndex as int?,
    );
  }

  @override
  List<Object?> get props => <Object?>[selectedCardIndex];
}
