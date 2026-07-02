import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class AlertsFilterBar extends StatelessWidget {
  const AlertsFilterBar({
    super.key,
    required this.totalCount,
    required this.unreadCount,
    required this.showUnreadOnly,
    required this.onFilterChanged,
    required this.onMarkAllRead,
  });

  final int totalCount;
  final int unreadCount;
  final bool showUnreadOnly;
  final ValueChanged<bool> onFilterChanged;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Right side: Filter buttons (RTL order - first is "الكل", second is "غير مقروءة")
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Button 1: الكل (All filter button)
            GestureDetector(
              onTap: () => onFilterChanged(false),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: !showUnreadOnly
                      ? AppColors.primary.withOpacity(0.08)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(100.r),
                  border: showUnreadOnly
                      ? Border.all(color: AppColors.offWhite, width: 1.w)
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Label
                    Text(
                      "الكل",
                      style: AppTextStyles.semiBold12(context).copyWith(
                        color: !showUnreadOnly
                            ? AppColors.primary
                            : AppColors.darkBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // Count Badge
                    Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: !showUnreadOnly
                            ? AppColors.white
                            : AppColors.offWhite.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          totalCount.toString(),
                          style: AppTextStyles.semiBold10(context).copyWith(
                            color: !showUnreadOnly
                                ? AppColors.primary
                                : AppColors.darkBlack,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(width: 12.w),

            // Button 2: غير مقروءة (Unread filter button)
            GestureDetector(
              onTap: () => onFilterChanged(true),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(
                    color: showUnreadOnly
                        ? AppColors.primary
                        : AppColors.offWhite,
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Label
                    Text(
                      "غير مقروءة",
                      style: AppTextStyles.semiBold12(context).copyWith(
                        color: showUnreadOnly
                            ? AppColors.primary
                            : AppColors.darkBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(width: 8.w),
                    // Count Badge
                    Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: showUnreadOnly
                            ? AppColors.primary.withOpacity(0.08)
                            : AppColors.offWhite.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          unreadCount.toString(),
                          style: AppTextStyles.semiBold10(context).copyWith(
                            color: showUnreadOnly
                                ? AppColors.primary
                                : AppColors.darkBlack,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // Left side: "تعيين الكل كمقروء" (Mark all as read)
        GestureDetector(
          onTap: onMarkAllRead,
          child: Text(
            "تعين الكل كمقروء",
            style: AppTextStyles.semiBold12(context).copyWith(
              color: AppColors.primary,
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
