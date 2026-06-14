import 'package:flutter_bloc/flutter_bloc.dart';
import 'payment_details_state.dart';

class PaymentDetailsCubit extends Cubit<PaymentDetailsState> {
  PaymentDetailsCubit() : super(const PaymentDetailsState());

  void changeCouponCode(String code) {
    emit(state.copyWith(
      couponCode: code,
      couponError: null,
    ));
  }

  void applyCoupon() {
    final code = state.couponCode.trim().toUpperCase();
    if (code == 'SPARKO15') {
      final discount = state.originalAmount * 0.15;
      emit(state.copyWith(
        isCouponApplied: true,
        discountAmount: discount,
        finalAmount: state.originalAmount - discount,
        couponError: null,
      ));
    } else if (code.isEmpty) {
      emit(state.copyWith(
        isCouponApplied: false,
        discountAmount: 0.0,
        finalAmount: state.originalAmount,
        couponError: null,
      ));
    } else {
      emit(state.copyWith(
        isCouponApplied: false,
        discountAmount: 0.0,
        finalAmount: state.originalAmount,
        couponError: 'كود الخصم غير صحيح',
      ));
    }
  }

  void removeCoupon() {
    emit(state.copyWith(
      couponCode: '',
      isCouponApplied: false,
      discountAmount: 0.0,
      finalAmount: state.originalAmount,
      couponError: null,
    ));
  }
}
