import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/routes/app_routes.dart';

import '../cubit/payment_details_cubit.dart';
import '../cubit/payment_details_state.dart';
import '../widgets/payment_coupon_field.dart';
import '../widgets/payment_summary_card.dart';

class PaymentDetailsScreen extends StatefulWidget {
  const PaymentDetailsScreen({super.key});

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  late final PaymentDetailsCubit _cubit;
  late final TextEditingController _couponController;

  @override
  void initState() {
    super.initState();
    _cubit = PaymentDetailsCubit();
    _couponController = TextEditingController();
  }

  @override
  void dispose() {
    _couponController.dispose();
    _cubit.close();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider<PaymentDetailsCubit>.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.gray1,
        body: SafeArea(
          child: BlocBuilder<PaymentDetailsCubit, PaymentDetailsState>(
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg.sp,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 8.sp),

                          // Custom App Bar
                          CustomAppBar(
                            showBackButton: true,
                            rightArrow: false,
                            showLogo: false,
                            title: 'بيانات الدفع',
                          ),

                          SizedBox(height: 24.sp),

                          // Congratulations Box
                          Container(
                            padding: EdgeInsets.all(12.sp),
                            decoration: BoxDecoration(
                              color: Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(24.r),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'تهانينا لك تم قبولك\nهذه بداية مسارك المهني الحقيقي.',
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(
                                        color: AppColors.secondary,
                                        height: 1.5,
                                      ),
                                ),
                                SizedBox(height: 8.sp),
                                Text(
                                  'يرجى التأكد من جاهزيتك للبدء قبل إتمام الدفع،\nحيث أن الرسوم غير قابلة للاسترداد بعد التأكيد.',
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.regular12(context)
                                      .copyWith(
                                        color: AppColors.darkBlack.withOpacity(
                                          0.6,
                                        ),
                                        height: 1.5,
                                      ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 24.sp),

                          // Credit Card Icon & "Do you have a code?" Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgIcon(
                                asset: AppAssets.creditCard,
                                width: 24.w,
                                height: 24.h,
                                color: AppColors.neutralBlack,
                              ),
                              SizedBox(height: 12.sp),
                              Text(
                                'هل لديك كود؟',
                                style: AppTextStyles.semiBold16(context)
                                    .copyWith(
                                      color: AppColors.darkBlack,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              SizedBox(height: 12.sp),
                              PaymentCouponField(
                                controller: _couponController,
                                onChanged: (value) =>
                                    _cubit.changeCouponCode(value),
                                onApply: () => _cubit.applyCoupon(),
                              ),
                              if (state.isCouponApplied) ...[
                                SizedBox(height: 8.sp),
                                Text(
                                  '✓ تم تطبيق خصم 15% — وفّرت 76.5 ر.س',
                                  style: AppTextStyles.semiBold11(
                                    context,
                                  ).copyWith(color: AppColors.accent),
                                ),
                              ] else if (state.couponError != null) ...[
                                SizedBox(height: 8.sp),
                                Text(
                                  state.couponError!,
                                  style: AppTextStyles.medium12(
                                    context,
                                  ).copyWith(color: AppColors.error),
                                ),
                              ],
                            ],
                          ),

                          SizedBox(height: 24.sp),

                          // Payment Summary Card
                          PaymentSummaryCard(
                            originalAmount: state.originalAmount,
                            discountAmount: state.discountAmount,
                            finalAmount: state.finalAmount,
                            isCouponApplied: state.isCouponApplied,
                          ),

                          SizedBox(height: 4.sp),

                          // VAT Disclaimer Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgIcon(
                                asset: AppAssets.lightBulb,
                                color: AppColors.warning,
                                width: 16.w,
                                height: 16.h,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'السعر شامل ضريبة القيمة المضافة VAT',
                                style: AppTextStyles.medium12(context).copyWith(
                                  color: AppColors.darkBlack.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24.sp),

                          // Available Payment Methods Card
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: AppColors.offWhite,
                                width: 1.w,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                'طرق الدفع المتاحة:\nApple Pay - Visa - مدى',
                                textAlign: TextAlign.start,
                                style: AppTextStyles.medium14(context).copyWith(
                                  color: AppColors.darkBlack,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 4.sp),

                          // Secure Transaction Disclaimer Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgIcon(
                                asset: AppAssets.lightBulb,
                                color: AppColors.warning,
                                width: 16.w,
                                height: 16.h,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'سيتم تحويلك إلى صفحة دفع آمنة لإتمام العملية 🔐',
                                style: AppTextStyles.medium12(context).copyWith(
                                  color: AppColors.darkBlack.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24.sp),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Button (Fixed at bottom)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: CustomButton(
                      height: 48.h,
                      borderRadius: 12.r,
                      backgroundColor: AppColors.primary,
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.paymentSuccesfull,
                          (route) => false,
                        );
                      },
                      text: 'أكمل الدفع',
                      textStyle: AppTextStyles.semiBold16(context).copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
