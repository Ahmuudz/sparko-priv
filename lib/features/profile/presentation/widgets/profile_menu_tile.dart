import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Reusable and customizable Profile Menu Option tile.
/// Renders standard RTL structures: trailing chevron/toggle on the far-left,
/// bold titles and gray description subtitles in the center, and custom leading icon container on the far-right.
class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.iconBgColor,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final Widget icon;
  final Color? iconBgColor;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.gray3, width: 1.w),
        ),
        child: Row(
          children: [
            // 1. Leading Icon Container (on the far-right under RTL)
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color:
                    iconBgColor ??
                    const Color(
                      0xFFDBD300,
                    ).withOpacity(0.08), // Soft yellow/gold tint
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: icon,
            ),
            SizedBox(width: 12.w),

            // 2. Texts (Name & Description)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.semiBold16(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: AppTextStyles.medium12(context).copyWith(
                      color: AppColors.slateGrey.withOpacity(0.5),
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),

            // 3. Trailing Control (on the far-left under RTL)
            trailing ??
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward_ios_rounded
                      : Icons.arrow_back_ios_new_rounded,
                  size: 14.sp,
                  color: AppColors.gray4.withOpacity(0.5),
                ),
          ],
        ),
      ),
    );
  }
}
