import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/generated/l10n.dart';

class DailyTasksListScreen extends StatelessWidget {
  const DailyTasksListScreen({super.key, this.programName});

  final String? programName;

  @override
  Widget build(BuildContext context) {
    final String activeProgramName =
        programName ?? S.of(context).tasksProgramName;
    final String defaultDate = S.of(context).defaultDate;

    // List of days mapping to their localization keys and parameters
    final List<Map<String, String>> daysList = [
      {'dayName': S.of(context).saturdayTasks, 'date': defaultDate},
      {'dayName': S.of(context).sundayTasks, 'date': defaultDate},
      {'dayName': S.of(context).mondayTasks, 'date': defaultDate},
      {'dayName': S.of(context).tuesdayTasks, 'date': defaultDate},
      {'dayName': S.of(context).wednesdayTasks, 'date': defaultDate},
      {'dayName': S.of(context).thursdayTasks, 'date': defaultDate},
    ];

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 12.h),

                // Premium Header / App Bar with Back Button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomAppBar(
                    showBackButton: true,
                    showLogo: false,
                    onBack: () => Navigator.of(context).pop(),
                  ),
                ),

                SizedBox(height: 12.h),

                // Scrollable content of the tasks page
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: 110.h, // Spacing to avoid bottom nav bar overlap
                    ),
                    children: [
                      // List Title: "قائمة مهام اسم البرنامج"
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          S.of(context).dailyTasksListHeader(activeProgramName),
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.darkBlack,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // List of days
                      ...daysList.map((dayData) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: GestureDetector(
                            onTap: () async {
                              final result = await Navigator.pushNamed(
                                context,
                                AppRoutes.dayTasks,
                                arguments: {
                                  'dayName': dayData['dayName']!,
                                  'date': dayData['date']!,
                                  'isEvaluated':
                                      dayData['dayName'] ==
                                      S.of(context).saturdayTasks,
                                },
                              );
                              if (result is int && context.mounted) {
                                Navigator.pop(context, result);
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(13.w),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(
                                  color: AppColors.offWhite,
                                  width: 1.w,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Chevron Arrow pointing forward (directionality-aware)

                                  // Date Chip and Day Title Column
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      // Date Chip
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 4.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.secondary
                                              .withOpacity(0.08),
                                          borderRadius: BorderRadius.circular(
                                            100.r,
                                          ),
                                        ),
                                        child: Text(
                                          dayData['date']!,
                                          style: AppTextStyles.medium12(context)
                                              .copyWith(
                                                color: AppColors.secondary,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ),

                                      SizedBox(height: 4.h),

                                      // Day Title (e.g. "مهام يوم السبت")
                                      Text(
                                        dayData['dayName']!,
                                        style: AppTextStyles.semiBold14(context)
                                            .copyWith(
                                              color: AppColors.darkBlack,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),

                                  Icon(
                                    Directionality.of(context) ==
                                            TextDirection.rtl
                                        ? Icons.chevron_right_rounded
                                        : Icons.chevron_left_rounded,
                                    color: AppColors.darkBlack.withOpacity(0.2),
                                    size: 24.sp,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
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
}
