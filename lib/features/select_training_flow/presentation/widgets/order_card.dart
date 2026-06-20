import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_text_chip.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.initials,
    this.statusLabel,
    this.statusColor,
    this.statusBackgroundColor,
    this.borderColor,
    this.messageText,
    this.messageColor,
    this.buttonText,
    this.onButtonClick,
    this.bottomBannerText,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String? statusLabel;
  final Color? statusColor;
  final Color? statusBackgroundColor;
  final Color? borderColor;
  final String? messageText;
  final Color? messageColor;
  final String? buttonText;
  final VoidCallback? onButtonClick;
  final String? bottomBannerText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(17.sp),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: borderColor ?? AppColors.offWhite,
            width: borderColor != null ? 1.5 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag / Chip (Left in RTL, so first child in LTR list)
                if (statusLabel != null)
                  CustomTextChip(
                    label: statusLabel!,
                    backgroundColor: statusBackgroundColor ??
                        (statusColor ?? AppColors.gray1).withOpacity(0.16),
                    textColor: statusColor ?? AppColors.gray4,
                  ),
                if (statusLabel != null) SizedBox(width: 12.w),

                // Title & Subtitle (Middle)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.semiBold16(context).copyWith(
                          color: AppColors.darkBlack,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.regular12(context).copyWith(
                          color: AppColors.gray4,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),

                // Initials Box (Right in RTL, so last child in LTR list)
                Container(
                  width: 60.w,
                  height: 60.w,
                  decoration: BoxDecoration(
                    color: AppColors.gray4.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.gray3),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initials,
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: AppColors.darkBlack,
                    ),
                  ),
                ),
              ],
            ),
            if (messageText != null || buttonText != null) ...[
              SizedBox(height: 12.h),
              if (messageText != null)
                Text(
                  messageText!,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.medium14(context).copyWith(
                    color: messageColor ?? AppColors.accent,
                  ),
                ),
              if (buttonText != null) ...[
                SizedBox(height: 8.h),
                OutlinedButton(
                  onPressed: onButtonClick,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: messageColor ?? AppColors.accent,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                  child: Text(
                    buttonText!,
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: messageColor ?? AppColors.accent,
                    ),
                  ),
                ),
              ],
            ],
            if (bottomBannerText != null) ...[
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.gray1,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.centerRight,
                child: Text(
                  bottomBannerText!,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.medium12(context).copyWith(
                    color: AppColors.gray4,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
