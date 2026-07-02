import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

/// Interactive custom Radio-styled Card for toggling training focus options.
class TrainingFocusCard extends StatelessWidget {
  const TrainingFocusCard({
    super.key,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.white,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : const Color(0xFFE2E8F0),
              width: 1.w,
            ),
          ),
          child: Row(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgIcon(
                asset: isSelected ? AppAssets.checkSelected : AppAssets.checkEmpty,
                width: 24.w,
                height: 24.h,
                color: isSelected ? AppColors.primary : AppColors.gray4,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: isRtl ? TextAlign.right : TextAlign.left,
                      style: AppTextStyles.semiBold14(context).copyWith(
                        color: isSelected ? AppColors.primary : AppColors.slateBlack,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      description,
                      textAlign: isRtl ? TextAlign.right : TextAlign.left,
                      style: AppTextStyles.regular12(context).copyWith(
                        color: AppColors.slateBlack.withValues(alpha: 0.5),
                        fontSize: 11.sp,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
