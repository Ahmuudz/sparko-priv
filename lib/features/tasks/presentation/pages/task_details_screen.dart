import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/generated/l10n.dart';
import 'tasks_screen.dart';

class TaskDetails {
  const TaskDetails({
    required this.goal,
    required this.steps,
    required this.deliverable,
    required this.deadline,
    required this.statusText,
    required this.statusColor,
    required this.statusBgColor,
  });

  final String goal;
  final List<String> steps;
  final String deliverable;
  final String deadline;
  final String statusText;
  final Color statusColor;
  final Color statusBgColor;
}

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  final TaskItem task;

  static TaskDetails getDetailsFor(TaskItem task, BuildContext context) {
    if (task.id == "2" || task.title.contains("تصميم واجهة Mock") || task.title.contains("Design mock interface")) {
      return TaskDetails(
        goal: S.of(context).task2DetailsGoal,
        steps: [
          S.of(context).task2DetailsStep1,
          S.of(context).task2DetailsStep2,
          S.of(context).task2DetailsStep3,
          S.of(context).task2DetailsStep4,
          S.of(context).task2DetailsStep5,
        ],
        deliverable: S.of(context).task2DetailsDeliverable,
        deadline: task.time,
        statusText: task.isCompleted ? S.of(context).taskStatusCompleted : S.of(context).taskStatusInProgress,
        statusColor: task.isCompleted ? AppColors.successGreen : AppColors.warning,
        statusBgColor: task.isCompleted ? AppColors.successGreenBg : AppColors.warningYellowBg,
      );
    }
    
    // Default task details for other tasks so they always have realistic, pixel-perfect content
    return TaskDetails(
      goal: S.of(context).defaultTaskGoal,
      steps: [
        S.of(context).defaultTaskStep1,
        S.of(context).defaultTaskStep2,
        S.of(context).defaultTaskStep3,
        S.of(context).defaultTaskStep4,
        S.of(context).defaultTaskStep5,
      ],
      deliverable: S.of(context).defaultTaskDeliverable,
      deadline: task.time,
      statusText: task.isCompleted ? S.of(context).taskStatusCompleted : S.of(context).taskStatusInProgress,
      statusColor: task.isCompleted ? AppColors.successGreen : AppColors.warning,
      statusBgColor: task.isCompleted ? AppColors.successGreenBg : AppColors.warningYellowBg,
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = getDetailsFor(task, context);

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            // App Bar (back button is direction-aware)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomAppBar(
                showBackButton: true,
                rightArrow: false, // Naturally place on right under RTL!
                showLogo: false,
                title: S.of(context).taskDetailsTitle,
                centerTitle: true,
                onBack: () => Navigator.of(context).pop(),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Task Category Badge & Title Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Expanded(
                          child: Text(
                            task.title,
                            style: AppTextStyles.semiBold20(context).copyWith(
                              color: AppColors.slateBlack,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                         SizedBox(width: 12.w),
                         // Badge (e.g. "تطبيقية") - RTL rendering
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            task.category,
                            style: AppTextStyles.semiBold12(context).copyWith(
                              color: AppColors.primary,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    // Section 1: هدف المهمة
                    Container(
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
                            S.of(context).taskGoal,
                            style: AppTextStyles.medium12(context).copyWith(
                              color: AppColors.gray4,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            details.goal,
                            style: AppTextStyles.semiBold14(context).copyWith(
                              color: AppColors.slateBlack,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              height: 1.6,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          
                          // Deadline & Status Columns
                          Row(
                            children: [
                              // Deadline (الموعد النهائي)
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      S.of(context).taskDeadline,
                                      style: AppTextStyles.medium12(context).copyWith(
                                        color: AppColors.gray4,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      details.deadline,
                                      style: AppTextStyles.semiBold14(context).copyWith(
                                        color: AppColors.slateBlack,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Status (الحالة)
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      S.of(context).taskStatus,
                                      style: AppTextStyles.medium12(context).copyWith(
                                        color: AppColors.gray4,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                    SizedBox(height: 6.h),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                                      decoration: BoxDecoration(
                                        color: details.statusBgColor,
                                        borderRadius: BorderRadius.circular(100.r),
                                      ),
                                      child: Text(
                                        details.statusText,
                                        style: AppTextStyles.semiBold12(context).copyWith(
                                          color: details.statusColor,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Section 2: خطوات التنفيذ
                    Container(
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
                            S.of(context).taskSteps,
                            style: AppTextStyles.medium12(context).copyWith(
                              color: AppColors.gray4,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ...details.steps.map((step) => Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: Text(
                              step,
                              style: AppTextStyles.medium14(context).copyWith(
                                color: AppColors.slateGrey,
                                fontSize: 14.sp,
                                height: 1.6,
                              ),
                            ),
                          )).toList(),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Section 3: المخرج المتوقع
                    Container(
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
                            S.of(context).taskDeliverable,
                            style: AppTextStyles.medium12(context).copyWith(
                              color: AppColors.gray4,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            details.deliverable,
                            style: AppTextStyles.semiBold14(context).copyWith(
                              color: AppColors.slateBlack,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Warning alert box (CustomNoteContainer)
                    if (!task.isCompleted) ...[
                      CustomNoteContainer(
                        text: S.of(context).taskDeadlineWarning,
                        icon: Icons.lightbulb_outline_rounded,
                      ),
                      SizedBox(height: 24.h),
                    ],

                    // Bottom Button
                    CustomButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.taskSubmission,
                          arguments: task,
                        );
                      },
                      text: S.of(context).taskSubmitButtonText,
                      backgroundColor: AppColors.primary,
                      borderRadius: 16.r,
                      height: 56.h,
                    ),
                    
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
