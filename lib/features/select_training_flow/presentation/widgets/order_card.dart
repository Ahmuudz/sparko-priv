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
    this.isSelected = false,
    this.onDetails,
    this.onTap,
    this.selectedMessage,
    this.selectedMessageColor,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String? statusLabel;
  final Color? statusColor;
  final bool isSelected;
  final VoidCallback? onDetails;
  final VoidCallback? onTap;
  final String? selectedMessage;
  final Color? selectedMessageColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected
                ? (statusColor ?? AppColors.accent)
                : AppColors.gray3,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          crossAxisAlignment:
              CrossAxisAlignment.start, // avatar top-aligns with the column
          children: [
            // Avatar — top edge matches the title, not the chip
            Padding(
              padding: EdgeInsets.only(
                top: statusLabel != null
                    ? 28.h
                    : 0, // chip height (~20) + gap (8)
              ),
              child: Container(
                width: 52.w,
                height: 52.w,
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: AppTextStyles.semiBold14(
                      context,
                    ).copyWith(color: AppColors.neutralBlack),
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (statusLabel != null) ...[
                    Align(
                      alignment: Alignment.topLeft,
                      child: CustomTextChip(
                        label: statusLabel!,
                        backgroundColor: (statusColor ?? AppColors.gray1)
                            .withOpacity(0.16),
                        textColor: statusColor ?? AppColors.gray4,
                      ),
                    ),
                    SizedBox(height: 8.h),
                  ],
                  Text(
                    title,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.semiBold14(context),
                  ),
                  Text(
                    subtitle,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.regular12(
                      context,
                    ).copyWith(color: AppColors.gray4),
                  ),
                  if (isSelected) ...[
                    SizedBox(height: 8.h),
                    Text(
                      selectedMessage ?? 'تم تحديد هذا الطلب.',
                      textAlign: TextAlign.right,
                      style: AppTextStyles.semiBold12(context).copyWith(
                        color:
                            selectedMessageColor ??
                            statusColor ??
                            AppColors.accent,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    OutlinedButton(
                      onPressed: onDetails,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color:
                              selectedMessageColor ??
                              statusColor ??
                              AppColors.accent,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        'عرض التفاصيل',
                        style: AppTextStyles.medium14(context).copyWith(
                          color:
                              selectedMessageColor ??
                              statusColor ??
                              AppColors.accent,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
