import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/tasks/presentation/pages/tasks_screen.dart';
import 'package:sparko/core/widgets/custom_check_radio.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_state.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/core/widgets/custom_button.dart';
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

  String _format24To12Hour(String time24, BuildContext context) {
    try {
      final parts = time24.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        final isRtl = Directionality.of(context) == TextDirection.rtl;
        final isAm = hour < 12;
        final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        final minuteStr = minute.toString().padLeft(2, '0');
        final hourStr = hour12.toString().padLeft(2, '0');
        if (isAm) {
          return isRtl ? '$hourStr:$minuteStr ص' : '$hourStr:$minuteStr AM';
        } else {
          return isRtl ? '$hourStr:$minuteStr م' : '$hourStr:$minuteStr PM';
        }
      }
    } catch (_) {}
    return time24;
  }

  @override
  Widget build(BuildContext context) {
    final String cleanDayName = dayName.replaceAll(RegExp(r'مهام يوم\s*'), '');

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<DayTimelineCubit, DayTimelineState>(
              builder: (context, state) {
                Widget bodyContent;

                if (state.status == DayTimelineStatus.loading ||
                    state.status == DayTimelineStatus.initial) {
                  bodyContent = const Center(child: CircularProgressIndicator());
                } else if (state.status == DayTimelineStatus.error) {
                  bodyContent = Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.errorMessage ?? 'تعذر تحميل قائمة المهام.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.medium14(context).copyWith(
                              color: AppColors.gray4,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          CustomButton(
                            onPressed: () => context.read<DayTimelineCubit>().load(),
                            text: 'إعادة المحاولة',
                            height: 40.h,
                            borderRadius: 10.r,
                            backgroundColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  final timeline = state.timeline;
                  final tasksList = timeline?.tasks ?? const <TimelineTask>[];
                  final evaluation = timeline?.dailyEvaluation;

                  bodyContent = ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: 110.h, // Spacing to avoid bottom nav bar overlap
                    ),
                    children: [
                      // List of task items
                      ...tasksList.asMap().entries.map((entry) {
                        final index = entry.key;
                        final timelineTask = entry.value;
                        final taskItem = TaskItem(
                          id: timelineTask.id,
                          title: timelineTask.title,
                          time: _format24To12Hour(timelineTask.taskTime, context),
                          category: timelineTask.category,
                          isCompleted: timelineTask.status == 'Completed',
                        );
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: DayTaskItemTile(
                            task: taskItem,
                            badge: '(${index + 1})',
                          ),
                        );
                      }),

                      SizedBox(height: 12.h),

                      // Today's Rating Banner (تقييم اليوم)
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.dayEvaluation,
                            arguments: {
                              'dayName': dayName,
                              'date': date,
                              'cubit': context.read<DayTimelineCubit>(),
                            },
                          );
                        },
                        child: _buildRatingBanner(context, evaluation),
                      ),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 12.h),

                    // Top Header Row with Title and Back Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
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

                    Expanded(child: bodyContent),
                  ],
                );
              },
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

  Widget _buildRatingBanner(BuildContext context, DailyEvaluation? evaluation) {
    final bool hasEvaluation = evaluation != null;

    final Color bannerBg = hasEvaluation
        ? const Color(0xFF34DEA7)
        : const Color(0xFF64748B);

    String bannerTitle = S.of(context).ratingTodayUnevaluated;
    if (hasEvaluation) {
      final ratingStr = evaluation.rating.toLowerCase();
      if (ratingStr == 'excellent') {
        bannerTitle = '${S.of(context).evaluationDetailsTitle}: ${S.of(context).ratingExcellent}';
      } else if (ratingStr == 'good') {
        bannerTitle = '${S.of(context).evaluationDetailsTitle}: ${S.of(context).ratingGood}';
      } else if (ratingStr == 'needsimprovement') {
        bannerTitle = '${S.of(context).evaluationDetailsTitle}: ${S.of(context).ratingNeedsImprovement}';
      } else {
        bannerTitle = '${S.of(context).evaluationDetailsTitle}: ${evaluation.rating}';
      }
    }

    final String? bannerSubtext = hasEvaluation
        ? evaluation.generalFeedback
        : null;

    final Color starColor = hasEvaluation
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
                if (bannerSubtext != null && bannerSubtext.isNotEmpty) ...[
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
      onTap: () async {
        await Navigator.pushNamed(context, AppRoutes.taskDetails, arguments: task);
        if (context.mounted) {
          context.read<DayTimelineCubit>().load();
        }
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
