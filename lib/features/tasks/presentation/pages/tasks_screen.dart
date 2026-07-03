import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/generated/l10n.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_state.dart';

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.time,
    required this.category,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String time;
  final String category;
  final bool isCompleted;
}

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, this.onTabChanged});

  final ValueChanged<int>? onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 12.h),

            // Header Page Title (Centered)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Center(
                child: Text(
                  S.of(context).tasksTitleCenter,
                  style: AppTextStyles.semiBold20(context).copyWith(
                    color: AppColors.darkBlack,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // Phase Cards list (Dynamic)
            Expanded(
              child: BlocBuilder<TasksCubit, TasksState>(
                builder: (context, state) {
                  if (state.status == TasksStatus.loading ||
                      state.status == TasksStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    );
                  } else if (state.status == TasksStatus.error) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              state.errorMessage ?? 'حدث خطأ أثناء تحميل البيانات.',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.medium14(context).copyWith(
                                color: AppColors.gray4,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            CustomButton(
                              onPressed: () => context
                                  .read<TasksCubit>()
                                  .loadProgramsProgress(),
                              text: 'إعادة المحاولة',
                              height: 40.h,
                              borderRadius: 10.r,
                              backgroundColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final programs = state.programsProgress;
                  if (programs.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Text(
                          state.errorMessage ?? 'لا توجد برامج تدريبية حالياً.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.medium14(context).copyWith(
                            color: AppColors.gray4,
                          ),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: 110.h, // Space for the bottom floating nav bar
                    ),
                    physics: const BouncingScrollPhysics(),
                    itemCount: programs.length,
                    itemBuilder: (context, index) {
                      final item = programs[index];
                      final percent = item.progressPercentage;

                      // Dynamic card properties based on progress percentage
                      final String title;
                      final String iconAsset;
                      final Color tintColor;
                      Widget? extraWidget;

                      if (percent < 50) {
                        title = S.of(context).tasksStartPhase;
                        iconAsset = AppAssets.arrowLogin;
                        tintColor = AppColors.primary;
                      } else if (percent < 100) {
                        title = S.of(context).tasksPracticePhase;
                        iconAsset = AppAssets.famiconsReload;
                        tintColor = AppColors.warning;
                      } else {
                        title = S.of(context).tasksPassedPhase;
                        iconAsset = AppAssets.tickCircle;
                        tintColor = AppColors.accent;
                        extraWidget = Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Total Hours Text
                            Text(
                              S.of(context).tasksTotalHours,
                              style: AppTextStyles.medium12(context).copyWith(
                                color: const Color(0xFF292D32),
                                fontSize: 12.sp,
                              ),
                            ),
                            // Issue Final Report Button
                            GestureDetector(
                              onTap: () {
                                AppSnackBar.show(
                                  context,
                                  S.of(context).tasksIssueReportMessage,
                                  type: AppSnackBarType.success,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 8.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: const Color(0xFFA7F3D0),
                                    width: 1.w,
                                  ),
                                ),
                                child: Text(
                                  S.of(context).tasksIssueReport,
                                  style: AppTextStyles.medium12(context).copyWith(
                                    color: AppColors.white,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: PhaseCard(
                          title: title,
                          programName: item.programName,
                          duration: item.duration,
                          progressPercent: percent,
                          iconAsset: iconAsset,
                          tintColor: tintColor,
                          extraWidget: extraWidget,
                          onTap: () async {
                            final result = await Navigator.pushNamed(
                              context,
                              AppRoutes.dailyTasksList,
                              arguments: <String, String>{
                                'programId': item.programId,
                                'programName': item.programName,
                              },
                            );
                            if (result is int &&
                                onTabChanged != null &&
                                context.mounted) {
                              onTabChanged!(result);
                            }
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PhaseCard extends StatelessWidget {
  const PhaseCard({
    super.key,
    required this.title,
    required this.programName,
    required this.duration,
    required this.progressPercent,
    required this.iconAsset,
    required this.tintColor,
    required this.onTap,
    this.extraWidget,
  });

  final String title;
  final String programName;
  final String duration;
  final int progressPercent;
  final String iconAsset;
  final Color tintColor;
  final VoidCallback onTap;
  final Widget? extraWidget;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: tintColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: tintColor.withOpacity(0.4), width: 1.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header: Circular Icon + Program Info (Right) & Title + Back arrow (Left)
            Row(
              children: [
                // Circular icon + Program info (Far right in RTL / Far left in LTR)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44.w,
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: tintColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 1.5,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: SvgIcon(
                          asset: iconAsset,
                          width: 24.w,
                          height: 24.h,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          programName,
                          style: AppTextStyles.semiBold16(context).copyWith(
                            color: AppColors.darkBlack,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          duration,
                          style: AppTextStyles.regular14(context).copyWith(
                            color: AppColors.darkBlack.withOpacity(0.5),
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                // Phase title + arrow-left (Far left in RTL / Far right in LTR)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.regular14(context).copyWith(
                        color: AppColors.darkBlack.withOpacity(0.5),
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Directionality.of(context) == TextDirection.rtl
                          ? Icons.chevron_right_rounded
                          : Icons.chevron_left_rounded,
                      color: AppColors.darkBlack.withOpacity(0.2),
                      size: 24.sp,
                    ),
                  ],
                ),
              ],
            ),

            // Extra Completed Phase Details (Total Hours and Report button)
            if (extraWidget != null) ...[SizedBox(height: 16.h), extraWidget!],

            SizedBox(height: 16.h),

            // Segmented Progress Bar
            Row(
              children: [
                Expanded(child: _buildSegment(progressPercent >= 10)),
                SizedBox(width: 8.w),
                Expanded(child: _buildSegment(progressPercent >= 50)),
                SizedBox(width: 8.w),
                Expanded(child: _buildSegment(progressPercent >= 100)),
                SizedBox(width: 12.w),
                Text(
                  "$progressPercent%",
                  style: AppTextStyles.medium12(
                    context,
                  ).copyWith(color: const Color(0xFF64748B), fontSize: 12.sp),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegment(bool isFilled) {
    return Container(
      height: 6.h,
      decoration: BoxDecoration(
        color: isFilled ? tintColor.withOpacity(0.3) : AppColors.white,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(
          color: isFilled ? tintColor.withOpacity(0.4) : AppColors.gray2,
          width: 1.w,
        ),
      ),
    );
  }
}
