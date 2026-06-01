import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.notificationCount,
    required this.onNotificationPressed,
  });

  final String name;
  final int notificationCount;
  final VoidCallback onNotificationPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Welcome text on the right (RTL aligned, first child)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).hello,
              style: AppTextStyles.medium12(
                context,
              ).copyWith(color: Colors.black.withOpacity(0.5), fontSize: 12.sp),
            ),
            SizedBox(height: 4.h),
            Text(
              name,
              style: AppTextStyles.semiBold16(context).copyWith(
                color: const Color(0xFF0F172B),
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        // Notification bell button on the left (last child)
        GestureDetector(
          onTap: onNotificationPressed,
          behavior: HitTestBehavior.opaque,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.gray3, width: 1.w),
                ),
                child: Center(
                  child: SvgIcon(
                    asset: AppAssets.notificationSolid,
                    height: 24.w,
                    width: 24.w,
                    color: AppColors.offWhite,
                  ),
                ),
              ),
              if (notificationCount > 0)
                Positioned(
                  top: 10.h,
                  right: 12
                      .w, // Positioned on top-left of the bell inside LTR coordinate space of stack
                  child: Container(
                    width: 7.w,
                    height: 7.h,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
