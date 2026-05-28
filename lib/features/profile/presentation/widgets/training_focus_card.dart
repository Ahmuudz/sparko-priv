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
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.08) : AppColors.white,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: isSelected ? AppColors.primary : const Color(0xFFE2E8F0),
              width: 1.w,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Tick Circle Check Status Icon (on far-right under RTL - rendered first)
              SvgIcon(
                asset: isSelected ? AppAssets.checkSelected : AppAssets.checkEmpty,
                width: 24.w,
                height: 24.h,
                color: isSelected ? AppColors.primary : AppColors.gray4,
              ),
              SizedBox(width: 10.w),

              // 2. Text stacks (Title & Description) (on the left - rendered second)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.semiBold14(context).copyWith(
                        color: isSelected ? AppColors.primary : AppColors.slateBlack,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      description,
                      style: AppTextStyles.regular12(context).copyWith(
                        color: AppColors.slateBlack.withOpacity(0.5),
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
