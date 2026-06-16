import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/generated/l10n.dart';
import '../pages/tasks_screen.dart';

class TaskHeaderCard extends StatelessWidget {
  const TaskHeaderCard({
    super.key,
    required this.task,
    required this.deadline,
    required this.statusColor,
    required this.statusBg,
    required this.statusText,
  });

  final TaskItem task;
  final String deadline;
  final Color statusColor;
  final Color statusBg;
  final String statusText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.offWhite,
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "المهمة (${task.id})",
            style: AppTextStyles.medium12(context).copyWith(
              color: AppColors.darkBlack.withOpacity(0.5),
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: AppTextStyles.semiBold16(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Status and Deadline Blue Box Row
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: const Color(0xFFBFDBFE),
                width: 0.6.w,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Deadline info
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).taskDeadline,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(
                        color: AppColors.secondary.withOpacity(0.8),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          color: AppColors.secondary,
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          deadline,
                          style: AppTextStyles.semiBold13(
                            context,
                          ).copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Status info
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).taskStatus,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(
                        color: AppColors.secondary.withOpacity(0.8),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(
                          100.r,
                        ),
                      ),
                      child: Text(
                        statusText,
                        style: AppTextStyles.semiBold12(
                          context,
                        ).copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
