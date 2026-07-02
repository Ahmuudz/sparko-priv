import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/tasks/presentation/cubit/daily_tasks_list_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/daily_tasks_list_state.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/generated/l10n.dart';

class DailyTasksListScreen extends StatelessWidget {
  const DailyTasksListScreen({super.key, this.programName});

  final String? programName;

  String _getDayName(DateTime dateTime, BuildContext context) {
    switch (dateTime.weekday) {
      case DateTime.saturday:
        return S.of(context).saturdayTasks;
      case DateTime.sunday:
        return S.of(context).sundayTasks;
      case DateTime.monday:
        return S.of(context).mondayTasks;
      case DateTime.tuesday:
        return S.of(context).tuesdayTasks;
      case DateTime.wednesday:
        return S.of(context).wednesdayTasks;
      case DateTime.thursday:
        return S.of(context).thursdayTasks;
      default:
        final locale = Localizations.localeOf(context).languageCode;
        final dayName = DateFormat('EEEE', locale).format(dateTime);
        return locale == 'ar' ? 'مهام يوم $dayName' : '$dayName Tasks';
    }
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<DailyTasksListCubit, DailyTasksListState>(
              builder: (context, state) {
                final String activeProgramName =
                    state.programName.isNotEmpty ? state.programName : (programName ?? S.of(context).tasksProgramName);

                Widget bodyContent;

                if (state.status == DailyTasksListStatus.loading ||
                    state.status == DailyTasksListStatus.initial) {
                  bodyContent = const Center(child: CircularProgressIndicator());
                } else if (state.status == DailyTasksListStatus.error) {
                  bodyContent = Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.errorMessage ?? 'تعذر تحميل قائمة الأيام.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.medium14(context).copyWith(
                              color: AppColors.gray4,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          CustomButton(
                            onPressed: () => context.read<DailyTasksListCubit>().load(),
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
                  // If we have dates from API, render them dynamically
                  final List<Map<String, String>> daysList = state.dates.isNotEmpty
                      ? state.dates.map((dateStr) {
                          DateTime? dateTime;
                          try {
                            dateTime = DateTime.parse(dateStr);
                          } catch (_) {}

                          String dayName = '';
                          String formattedDate = '';
                          if (dateTime != null) {
                            dayName = _getDayName(dateTime, context);
                            formattedDate = _formatDate(dateTime);
                          } else {
                            dayName = S.of(context).saturdayTasks;
                            formattedDate = S.of(context).defaultDate;
                          }

                          return {
                            'dayName': dayName,
                            'date': formattedDate,
                            'rawDate': dateStr,
                          };
                        }).toList()
                      : [
                          {'dayName': S.of(context).saturdayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-01'},
                          {'dayName': S.of(context).sundayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-02'},
                          {'dayName': S.of(context).mondayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-03'},
                          {'dayName': S.of(context).tuesdayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-04'},
                          {'dayName': S.of(context).wednesdayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-05'},
                          {'dayName': S.of(context).thursdayTasks, 'date': S.of(context).defaultDate, 'rawDate': '2026-03-06'},
                        ];

                  bodyContent = ListView(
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
                                  'rawDate': dayData['rawDate']!,
                                  'programId': state.programId,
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
                  );
                }

                return Column(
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
}
