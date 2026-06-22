import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'payment_details_state.dart';

class PaymentDetailsCubit extends Cubit<PaymentDetailsState> {
  PaymentDetailsCubit({
    required PaymentDetailsArgs args,
    required CalculatePaymentPriceUseCase calculatePriceUseCase,
    required InitializePaymentUseCase initializePaymentUseCase,
    required VerifyPaymentUseCase verifyPaymentUseCase,
  }) : _args = args,
       _calculatePriceUseCase = calculatePriceUseCase,
       _initializePaymentUseCase = initializePaymentUseCase,
       _verifyPaymentUseCase = verifyPaymentUseCase,
       super(const PaymentDetailsState());

  final PaymentDetailsArgs _args;
  final CalculatePaymentPriceUseCase _calculatePriceUseCase;
  final InitializePaymentUseCase _initializePaymentUseCase;
  final VerifyPaymentUseCase _verifyPaymentUseCase;

  Future<void> loadPrice() {
    return _calculatePrice(couponCode: state.couponCode);
  }

  void changeCouponCode(String code) {
    emit(
      state.copyWith(
        couponCode: code,
        status: state.hasPrice
            ? PaymentDetailsStatus.ready
            : PaymentDetailsStatus.initial,
        message: null,
      ),
    );
  }

  Future<void> applyCoupon() {
    return _calculatePrice(couponCode: state.couponCode);
  }

  Future<void> startPayment() async {
    if (state.isBusy) {
      return;
    }
    if (_args.applicationId.isEmpty) {
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.paymentFailed,
          message: 'لا يمكن بدء الدفع بدون رقم الطلب.',
          checkoutUrl: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: PaymentDetailsStatus.initializing,
        message: null,
        checkoutUrl: null,
      ),
    );

    try {
      final result = await _initializePaymentUseCase(
        applicationId: _args.applicationId,
        couponCode: state.couponCode,
      );
      if (result.checkoutUrl.isEmpty) {
        emit(
          state.copyWith(
            status: PaymentDetailsStatus.paymentFailed,
            message: 'لم يتم استلام رابط الدفع.',
            checkoutUrl: null,
            invoiceNumber: result.invoiceNumber,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.checkoutReady,
          checkoutUrl: result.checkoutUrl,
          invoiceNumber: result.invoiceNumber,
          message: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.paymentFailed,
          message: _messageFromError(error),
          checkoutUrl: null,
        ),
      );
    }
  }

  void cancelCheckout() {
    emit(
      state.copyWith(
        status: PaymentDetailsStatus.ready,
        message: 'تم إلغاء عملية الدفع.',
        checkoutUrl: null,
      ),
    );
  }

  Future<void> verifyPayment(String chargeId) async {
    if (chargeId.isEmpty) {
      cancelCheckout();
      return;
    }

    emit(
      state.copyWith(
        status: PaymentDetailsStatus.verifying,
        message: null,
        checkoutUrl: null,
      ),
    );

    try {
      final result = await _verifyPaymentUseCase(chargeId);
      if (result.isCaptured) {
        emit(
          state.copyWith(
            status: PaymentDetailsStatus.paid,
            verificationResult: result,
            invoiceNumber: result.invoiceNumber.isNotEmpty
                ? result.invoiceNumber
                : state.invoiceNumber,
            message: null,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.paymentFailed,
          verificationResult: result,
          message: 'فشلت عملية الدفع أو تم إلغاؤها.',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.paymentFailed,
          message: _messageFromError(error),
        ),
      );
    }
  }

  Future<void> _calculatePrice({String? couponCode}) async {
    emit(
      state.copyWith(status: PaymentDetailsStatus.loadingPrice, message: null),
    );
    try {
      final price = await _calculatePriceUseCase(
        programType: _args.programType,
        duration: _args.duration,
        couponCode: couponCode,
      );
      emit(
        state.copyWith(
          status: PaymentDetailsStatus.ready,
          price: price,
          message: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: state.hasPrice
              ? PaymentDetailsStatus.ready
              : PaymentDetailsStatus.priceError,
          message: _messageFromError(error),
        ),
      );
    }
  }

  String _messageFromError(Object error) {
    if (error is AppException && error.message.isNotEmpty) {
      return error.message;
    }
    return 'حدث خطأ غير متوقع. حاول مرة أخرى.';
  }
}
