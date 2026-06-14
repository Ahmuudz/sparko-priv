import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class PaymentCouponField extends StatelessWidget {
  const PaymentCouponField({
    super.key,
    required this.controller,
    required this.onApply,
    this.onChanged,
  });

  final TextEditingController controller;
  final VoidCallback onApply;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.offWhite, width: 1.w),
      ),
      child: Row(
        children: [
          SvgIcon(
            asset: AppAssets.ticketDiscount,
            width: 24.w,
            height: 24.h,
            color: AppColors.darkBlack,
          ),

          // Text input in the middle
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: TextFormField(
                controller: controller,
                onChanged: onChanged,
                textAlign: TextAlign.right,
                style: AppTextStyles.medium14(context).copyWith(
                  color: AppColors.darkBlack,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  hintText: 'SPARKO15',
                  hintStyle: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: AppColors.darkBlack.withOpacity(0.3)),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: onApply,
            child: Container(
              height: 28.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(14.r),
              ),
              alignment: Alignment.center,
              child: Text(
                'تطبيق',
                style: AppTextStyles.medium14(
                  context,
                ).copyWith(color: AppColors.white, height: 1.2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
