import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

enum PaymentDetailsStatus {
  initial,
  loadingPrice,
  ready,
  priceError,
  initializing,
  checkoutReady,
  verifying,
  paid,
  paymentFailed,
}

const Object _unset = Object();

class PaymentDetailsState extends Equatable {
  const PaymentDetailsState({
    this.status = PaymentDetailsStatus.initial,
    this.couponCode = '',
    this.price,
    this.message,
    this.checkoutUrl,
    this.invoiceNumber,
    this.verificationResult,
  });

  final PaymentDetailsStatus status;
  final String couponCode;
  final PaymentPriceBreakdown? price;
  final String? message;
  final String? checkoutUrl;
  final String? invoiceNumber;
  final PaymentVerificationResult? verificationResult;

  bool get isCouponApplied => (price?.discount ?? 0) > 0;
  bool get hasPrice => price != null;
  bool get isLoadingPrice => status == PaymentDetailsStatus.loadingPrice;
  bool get isInitializing => status == PaymentDetailsStatus.initializing;
  bool get isVerifying => status == PaymentDetailsStatus.verifying;
  bool get hasPaymentFailure => status == PaymentDetailsStatus.paymentFailed;
  bool get isBusy => isLoadingPrice || isInitializing || isVerifying;

  double get originalAmount => price?.originalPrice ?? 0;
  double get discountAmount => price?.discount ?? 0;
  double get finalAmount => price?.finalPrice ?? 0;
  String get currency => price?.currency ?? '';

  PaymentDetailsState copyWith({
    PaymentDetailsStatus? status,
    String? couponCode,
    PaymentPriceBreakdown? price,
    Object? message = _unset,
    Object? checkoutUrl = _unset,
    Object? invoiceNumber = _unset,
    Object? verificationResult = _unset,
  }) {
    return PaymentDetailsState(
      status: status ?? this.status,
      couponCode: couponCode ?? this.couponCode,
      price: price ?? this.price,
      message: identical(message, _unset) ? this.message : message as String?,
      checkoutUrl: identical(checkoutUrl, _unset)
          ? this.checkoutUrl
          : checkoutUrl as String?,
      invoiceNumber: identical(invoiceNumber, _unset)
          ? this.invoiceNumber
          : invoiceNumber as String?,
      verificationResult: identical(verificationResult, _unset)
          ? this.verificationResult
          : verificationResult as PaymentVerificationResult?,
    );
  }

  @override
  List<Object?> get props => [
    status,
    couponCode,
    price,
    message,
    checkoutUrl,
    invoiceNumber,
    verificationResult,
  ];
}
