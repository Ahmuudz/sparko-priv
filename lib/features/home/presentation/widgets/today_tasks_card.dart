import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/generated/l10n.dart';

class TodayTasksCard extends StatelessWidget {
  const TodayTasksCard({
    super.key,
    required this.date,
    this.hasActiveTraining = true,
    this.completionPercentage = 0,
    this.totalTasks = 0,
    this.inProgressTasks = 0,
    this.completedTasks = 0,
    this.onStartPressed,
  });

  final String date;
  final bool hasActiveTraining;
  final int completionPercentage;
  final int totalTasks;
  final int inProgressTasks;
  final int completedTasks;
  final VoidCallback? onStartPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Row (Progress Badge + Title & Date)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Right: Title & Date (RTL aligned, first child)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: AppTextStyles.regular11(context).copyWith(
                      color: AppColors.white.withOpacity(0.7),
                      fontSize: 11.sp,
                    ),
                  ),
                  if (hasActiveTraining) ...[
                    SizedBox(height: 2.h),
                    Text(
                      S.of(context).homeTodayTasks,
                      style: AppTextStyles.semiBold20(context).copyWith(
                        color: AppColors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),

              // Left: Progress Badge (e.g. 85% ✓, last child)
              if (hasActiveTraining)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        color: AppColors.gradientTealEnd,
                        size: 16.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "$completionPercentage%",
                        style: AppTextStyles.semiBold12(
                          context,
                        ).copyWith(color: AppColors.white, fontSize: 12.sp),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          if (!hasActiveTraining) ...[
            SizedBox(height: 28.h),
            Text(
              S.of(context).homeNoTasksToday,
              style: AppTextStyles.semiBold24(context).copyWith(
                color: AppColors.white,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 6.h),
            Text(
              S.of(context).homeNotEnrolled,
              style: AppTextStyles.regular14(context).copyWith(
                color: AppColors.white.withOpacity(0.8),
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
          ] else ...[
            SizedBox(height: 16.h),

            // Statistics Row (Tasks, In Progress, Completed)
            Row(
              children: [
                // Right (Total Tasks) - Index 1 in visual row from right in RTL
                Expanded(
                  child: _buildStatBox(
                    context: context,
                    value: totalTasks.toString(),
                    label: S.of(context).homeStatTasks,
                  ),
                ),
                SizedBox(width: 12.w),

                // Middle (In Progress)
                Expanded(
                  child: _buildStatBox(
                    context: context,
                    value: inProgressTasks.toString(),
                    label: S.of(context).homeStatInProgress,
                  ),
                ),
                SizedBox(width: 12.w),

                // Left (Completed) - Index 3 in visual row from right in RTL
                Expanded(
                  child: _buildStatBox(
                    context: context,
                    value: completedTasks.toString(),
                    label: S.of(context).homeStatCompleted,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Action Button: "ابدأ مهام اليوم"
            SizedBox(
              height: 48.h,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onStartPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.secondary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  S.of(context).homeStartTasks,
                  style: AppTextStyles.semiBold16(context).copyWith(
                    color: AppColors.secondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatBox({
    required BuildContext context,
    required String value,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.24),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.semiBold24(context).copyWith(
              color: AppColors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: AppTextStyles.medium12(
              context,
            ).copyWith(color: AppColors.white, fontSize: 12.sp),
          ),
        ],
      ),
    );
  }
}
