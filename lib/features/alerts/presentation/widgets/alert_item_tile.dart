import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class AlertItemTile extends StatelessWidget {
  const AlertItemTile({
    super.key,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.isRead,
    required this.isSuccessStyle, // If true, teal background with white icon. If false, warning yellow tint.
    this.onTap,
  });

  final String title;
  final String body;
  final String time;
  final IconData icon;
  final bool isRead;
  final bool isSuccessStyle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: isRead
              ? AppColors.white
              : AppColors.primary.withOpacity(
                  0.08,
                ), // Unread gets orange tint background
          borderRadius: BorderRadius.circular(24.r),
          border: isRead
              ? Border.all(color: AppColors.offWhite, width: 1.w)
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Circular Icon Container (first child, renders on far-right in RTL)
            Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                color: isSuccessStyle
                    ? AppColors.primary
                    : AppColors.warning.withOpacity(
                        0.08,
                      ), // Success is teal green, others get warning yellow tint
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 3,
                    offset: const Offset(0, 1.5),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 24.sp,
                  color: isSuccessStyle ? AppColors.white : AppColors.warning,
                ),
              ),
            ),

            SizedBox(width: 12.w),

            // 2. Alert Details Column (second child, occupies middle space in RTL)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // start in RTL is RIGHT, so text aligns right next to the icon!
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.semiBold16(context).copyWith(
                      color: AppColors.darkBlack,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    body,
                    style: AppTextStyles.regular14(context).copyWith(
                      color: AppColors.darkBlack.withOpacity(0.5),
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    time,
                    style: AppTextStyles.regular12(context).copyWith(
                      color: AppColors.darkBlack.withOpacity(0.4),
                      fontSize: 12.sp,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),

            SizedBox(width: 8.w),

            // 3. Unread Orange Dot (last child, renders on far-left in RTL)
            if (!isRead)
              Container(
                width: 8.w,
                height: 8.h,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              )
            else
              SizedBox(width: 8.w), // Balanced space placeholder
          ],
        ),
      ),
    );
  }
}
