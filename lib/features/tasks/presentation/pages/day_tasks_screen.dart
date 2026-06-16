import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/tasks/presentation/pages/tasks_screen.dart';
import 'package:sparko/core/widgets/custom_check_radio.dart';
import 'package:sparko/generated/l10n.dart';

class DayTasksScreen extends StatelessWidget {
  const DayTasksScreen({
    super.key,
    required this.dayName,
    required this.date,
    this.isEvaluated = false,
  });

  final String dayName;
  final String date;
  final bool isEvaluated;

  List<Map<String, dynamic>> _getTasksData(BuildContext context) {
    return [
      {
        'id': '1',
        'badge': '(1)',
        'title': S.of(context).task1Title,
        'time': S.of(context).task1Time,
        'category': S.of(context).task1Category,
        'isCompleted': true,
      },
      {
        'id': '2',
        'badge': '(2)',
        'title': S.of(context).task2Title,
        'time': S.of(context).task2Time,
        'category': S.of(context).task2Category,
        'isCompleted': true,
      },
      {
        'id': '3',
        'badge': '(3)',
        'title': S.of(context).task3Title,
        'time': S.of(context).task3Time,
        'category': S.of(context).task3Category,
        'isCompleted': true,
      },
      {
        'id': '4',
        'badge': '(4)', // Matches figma mockup skipping (4)
        'title': S.of(context).task4Title,
        'time': S.of(context).task4Time,
        'category': S.of(context).task4Category,
        'isCompleted': false,
      },
      {
        'id': '5',
        'badge': '(5)',
        'title': S.of(context).task5Title,
        'time': S.of(context).task5Time,
        'category': S.of(context).task5Category,
        'isCompleted': false,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final tasksData = _getTasksData(context);
    final String cleanDayName = dayName.replaceAll(RegExp(r'مهام يوم\s*'), '');

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 12.h),

                // Top Header Row with Title and Back Button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      // Header Title: "قائمة مهام اليوم، السبت 01/03/2026"

                      // Circular-ish Back Button
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.gray3),
                          ),
                          child: Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.arrow_back_rounded
                                : Icons.arrow_forward_rounded,
                            size: 20.sp,
                            color: AppColors.neutralBlack,
                          ),
                        ),
                      ),

                      SizedBox(width: 48.w),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${S.of(context).tasksTitle}، $cleanDayName ",
                            style: AppTextStyles.semiBold14(context).copyWith(
                              color: AppColors.darkBlack,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            date,
                            style: AppTextStyles.semiBold14(context).copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16.h),

                // Scrollable tasks list
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: 110.h, // Spacing to avoid bottom nav bar overlap
                    ),
                    children: [
                      // List of task items
                      ...tasksData.map((data) {
                        final task = TaskItem(
                          id: data['id'] as String,
                          title: data['title'] as String,
                          time: data['time'] as String,
                          category: data['category'] as String,
                          isCompleted: data['isCompleted'] as bool,
                        );
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: DayTaskItemTile(
                            task: task,
                            badge: data['badge'] as String,
                          ),
                        );
                      }),

                      SizedBox(height: 12.h),

                      // Today's Rating Banner (تقييم اليوم)
                      GestureDetector(
                        onTap: isEvaluated
                            ? () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.dayEvaluation,
                                  arguments: {
                                    'dayName': dayName,
                                    'date': date,
                                  },
                                );
                              }
                            : null,
                        child: _buildRatingBanner(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Bottom Navigation Bar
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 26.h),
                child: CustomFloatingNavBar(
                  selectedIndex: 1, // "مهامي" is active
                  onTabSelected: (index) {
                    if (index != 1) {
                      Navigator.pop(context, index);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingBanner(BuildContext context) {
    final Color bannerBg = isEvaluated
        ? const Color(0xFF34DEA7)
        : const Color(0xFF64748B);
    final String bannerTitle = isEvaluated
        ? S.of(context).ratingTodayGood
        : S.of(context).ratingTodayUnevaluated;
    final String? bannerSubtext = isEvaluated
        ? S.of(context).ratingTodaySubtext
        : null;
    final Color starColor = isEvaluated
        ? const Color(0xFFFCD34D)
        : const Color(0xFF94A3B8);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: bannerBg,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        children: [
          // Right Side Star Icon Container (rendered on the far right in RTL)
          Container(
            width: 44.w,
            height: 44.h,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(Icons.star_rounded, color: starColor, size: 28.sp),
            ),
          ),

          SizedBox(width: 8.w),

          // Text details column (aligned to start/right in RTL)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  bannerTitle,
                  style: AppTextStyles.semiBold14(context).copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                  textAlign: TextAlign.start,
                ),
                if (bannerSubtext != null) ...[
                  SizedBox(height: 2.h),
                  Text(
                    bannerSubtext,
                    style: AppTextStyles.medium12(context).copyWith(
                      color: AppColors.white.withOpacity(0.9),
                      fontSize: 12.sp,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ],
              ],
            ),
          ),

          const Spacer(),

          // Left Side chevron (pointing forward/left in RTL, rendered on the far left in RTL)
          Icon(
            Directionality.of(context) == TextDirection.rtl
                ? Icons.chevron_right_rounded
                : Icons.chevron_left_rounded,
            color: AppColors.white.withOpacity(0.5),
            size: 20.sp,
          ),
        ],
      ),
    );
  }
}

class DayTaskItemTile extends StatelessWidget {
  const DayTaskItemTile({super.key, required this.task, required this.badge});

  final TaskItem task;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.taskDetails, arguments: task);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 13.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.offWhite, width: 1.w),
        ),
        child: Row(
          children: [
            // Status indicator (rendered on the far right in RTL, left in LTR)
            _buildStatusIndicator(context),

            SizedBox(width: 12.w),

            // Title and time info column (middle)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Time and Number Badge Row (top line)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Number Badge: (1) (renders on the right in RTL, left in LTR)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          badge,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: AppColors.secondary,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(width: 8.w),

                      // Time (renders on the left of the badge in RTL, right in LTR)
                      Text(
                        task.time,
                        style: AppTextStyles.regular12(context).copyWith(
                          color: AppColors.darkBlack.withOpacity(0.5),
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),

                  // Task Title (bottom line, aligned to start/right in RTL)
                  Text(
                    task.title,
                    style: AppTextStyles.semiBold14(
                      context,
                    ).copyWith(color: AppColors.darkBlack),
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Completed badge (rendered on the left in RTL, right in LTR)
            if (task.isCompleted) ...[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF34DEA7).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  S.of(context).taskCompletedText,
                  style: AppTextStyles.medium12(context).copyWith(
                    color: const Color(0xFF34DEA7),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
            ],

            // Chevron arrow (rendered on the far left in RTL, right in LTR)
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_right_rounded
                  : Icons.chevron_left_rounded,
              color: AppColors.darkBlack.withOpacity(0.2),
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(BuildContext context) {
    return Container(
      width: 48.w,
      height: 48.h,
      decoration: BoxDecoration(
        color: task.isCompleted
            ? const Color(0xFF34DEA7).withOpacity(0.08)
            : AppColors.warning.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Center(
        child: CustomCheckRadio(
          isSelected: task.isCompleted,
          size: 24,
          selectedColor: const Color(0xFF34DEA7),
          unselectedColor: AppColors.warning,
        ),
      ),
    );
  }
}
