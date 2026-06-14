import 'package:equatable/equatable.dart';

class PaymentDetailsState extends Equatable {
  const PaymentDetailsState({
    this.couponCode = '',
    this.isCouponApplied = false,
    this.couponError,
    this.originalAmount = 510.0,
    this.discountAmount = 0.0,
    this.finalAmount = 510.0,
  });

  final String couponCode;
  final bool isCouponApplied;
  final String? couponError;
  final double originalAmount;
  final double discountAmount;
  final double finalAmount;

  PaymentDetailsState copyWith({
    String? couponCode,
    bool? isCouponApplied,
    String? couponError,
    double? originalAmount,
    double? discountAmount,
    double? finalAmount,
  }) {
    return PaymentDetailsState(
      couponCode: couponCode ?? this.couponCode,
      isCouponApplied: isCouponApplied ?? this.isCouponApplied,
      couponError: couponError, // Can be explicitly cleared by setting to null
      originalAmount: originalAmount ?? this.originalAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      finalAmount: finalAmount ?? this.finalAmount,
    );
  }

  @override
  List<Object?> get props => [
        couponCode,
        isCouponApplied,
        couponError,
        originalAmount,
        discountAmount,
        finalAmount,
      ];
}
