import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class PaymentSummaryCard extends StatelessWidget {
  const PaymentSummaryCard({
    super.key,
    required this.originalAmount,
    required this.discountAmount,
    required this.finalAmount,
    required this.isCouponApplied,
  });

  final double originalAmount;
  final double discountAmount;
  final double finalAmount;
  final bool isCouponApplied;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.offWhite, width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'تفاصيل الدفع',
                  textAlign: TextAlign.right,
                  style: AppTextStyles.semiBold18(context).copyWith(
                    color: AppColors.darkBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              SvgIcon(
                asset: AppAssets.receiptItem,
                width: 24.w,
                height: 24.h,
                color: AppColors.darkBlack,
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Breakdown section
          Column(
            children: [
              // Row 1: Original Course Fee
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'التدريب التعاوني (3 أشهر)',
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                  ),

                  Text(
                    originalAmount.toStringAsFixed(0),
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                  ),
                ],
              ),

              // Row 2: Discount (Only shown if coupon applied)
              if (isCouponApplied) ...[
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'خصم الكود (15%)',
                      style: AppTextStyles.semiBold11(
                        context,
                      ).copyWith(color: AppColors.accent),
                    ),
                    Text(
                      '${discountAmount.toStringAsFixed(1)}',
                      style: AppTextStyles.semiBold11(
                        context,
                      ).copyWith(color: AppColors.accent),
                    ),
                  ],
                ),
              ],

              SizedBox(height: 12.h),
              Divider(color: AppColors.gray3, thickness: 1.h, height: 1.h),
              SizedBox(height: 12.h),

              // Row 3: Final Total
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'الأجمالي النهائي',
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: AppColors.darkBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        finalAmount.toStringAsFixed(1),
                        style: AppTextStyles.semiBold14(context).copyWith(
                          color: AppColors.darkBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4.sp),

                      Text(
                        '﷼',
                        style: AppTextStyles.semiBold14(context).copyWith(
                          color: AppColors.darkBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
