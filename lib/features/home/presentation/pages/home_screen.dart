import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_dialog_helper.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_state.dart';
import 'package:sparko/features/home/presentation/cubit/home_cubit.dart';
import 'package:sparko/features/home/presentation/cubit/home_state.dart';
import 'package:sparko/features/home/presentation/widgets/home_header.dart';
import 'package:sparko/features/home/presentation/widgets/quick_actions_section.dart';
import 'package:sparko/features/home/presentation/widgets/student_id_card.dart';
import 'package:sparko/features/home/presentation/widgets/today_tasks_card.dart';
import 'package:sparko/generated/l10n.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final datePattern = locale == 'ar' ? 'EEEE، d MMMM y' : 'EEEE, d MMMM y';
    final formattedDate = DateFormat(
      datePattern,
      locale,
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.status == HomeStatus.loading ||
                state.status == HomeStatus.initial) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              );
            } else if (state.status == HomeStatus.error) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.errorMessage ?? 'حدث خطأ أثناء تحميل البيانات.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(color: AppColors.gray4),
                      ),
                      SizedBox(height: 12.h),
                      CustomButton(
                        onPressed: () =>
                            context.read<HomeCubit>().loadHomeSummary(),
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

            final summary = state.summary!;
            final hasActiveTraining = summary.totalTasks > 0;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Top Greeting Header
                  BlocBuilder<AlertsCubit, AlertsState>(
                    builder: (context, alertsState) {
                      return HomeHeader(
                        name: summary.traineeName,
                        photoUrl: summary.photoUrl,
                        notificationCount: alertsState.unreadCount,
                        onNotificationPressed: () async {
                          await Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.alerts);
                          if (context.mounted) {
                            context.read<AlertsCubit>().loadNotifications();
                          }
                        },
                      );
                    },
                  ),

                  SizedBox(height: 24.h),

                  // 2. Today's Tasks Blue Card
                  TodayTasksCard(
                    date: formattedDate,
                    hasActiveTraining: hasActiveTraining,
                    completionPercentage: summary.progressPercentage,
                    totalTasks: summary.totalTasks,
                    inProgressTasks: summary.inProgressTasks,
                    completedTasks: summary.completedTasks,
                    onStartPressed: () {
                      AppSnackBar.show(
                        context,
                        S.of(context).homeStartTasksMessage,
                        type: AppSnackBarType.success,
                      );
                    },
                  ),

                  SizedBox(height: 24.h),

                  // 3. Green Student ID Card
                  StudentIdCard(
                    hasActiveTraining:
                        summary.cardStatus == 'Active' ||
                        summary.cardStatus == 'Expired',
                    studentName: summary.traineeName,
                    studentId: summary.spkId,
                    university: S.of(context).mockUniversity,
                    specialty: S.of(context).mockSpecialty,
                    statusText: summary.cardStatus == 'Active'
                        ? S.of(context).activeStatusText
                        : S.of(context).ticketStatusExpired,
                    onCardPressed: () {
                      AppSnackBar.show(
                        context,
                        S.of(context).showCardMessage,
                        type: AppSnackBarType.success,
                      );
                    },
                  ),

                  SizedBox(height: 24.h),

                  // 4. Quick Actions Container Block
                  QuickActionsSection(
                    onTrainingPressed: () {
                      switch (summary.opportunityActionRoute) {
                        case 'RestrictionModal':
                          AppDialogHelper.showCustom(
                            context: context,
                            icon: Container(
                              width: 100.w,
                              height: 100.h,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.08),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: SvgIcon(
                                asset: AppAssets.infoOutlineRounded,
                                color: AppColors.primary,
                                width: 44.w,
                                height: 44.h,
                              ),
                            ),
                            message: Localizations.localeOf(context).languageCode == 'ar'
                                ? 'لايمكنك عرض الفرص،\nانت الآن في رحلة تدريب ميداني'
                                : 'You cannot view opportunities,\nyou are currently in a field training journey',
                            actions: [
                              CustomButton(
                                onPressed: () => Navigator.pop(context),
                                text: S.of(context).trainingDetailsBackToHome,
                                backgroundColor: AppColors.primary,
                                borderRadius: 16.r,
                                height: 48.h,
                              ),
                            ],
                          );
                          break;
                        case 'TrackApplications':
                          Navigator.pushNamed(
                            context,
                            AppRoutes.ordersTracking,
                          );
                          break;
                        case 'SetupFlow':
                          Navigator.pushNamed(
                            context,
                            AppRoutes.selectTrainingProgram,
                          );
                          break;
                        default:
                          AppSnackBar.show(
                            context,
                            S.of(context).quickActionOpportunitiesMessage,
                            type: AppSnackBarType.success,
                          );
                      }
                    },
                    onCommunityPressed: () {
                      AppSnackBar.show(
                        context,
                        S.of(context).quickActionCommunityMessage,
                        type: AppSnackBarType.success,
                      );
                    },
                    onExcusesPressed: () {
                      AppSnackBar.show(
                        context,
                        S.of(context).quickActionExcusesMessage,
                        type: AppSnackBarType.success,
                      );
                    },
                    onCvPressed: () {
                      AppSnackBar.show(
                        context,
                        S.of(context).quickActionCreateCvMessage,
                        type: AppSnackBarType.success,
                      );
                    },
                    onDevelopmentProgramsPressed: () {
                      showDialog(
                        context: context,
                        barrierColor: Colors.black.withValues(alpha: 0.4),
                        builder: (BuildContext context) {
                          return Dialog(
                            backgroundColor: Colors.transparent,
                            insetPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            elevation: 0,
                            child: Container(
                              width: 398.w,
                              height: 254.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 24.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(32.r),
                              ),
                              child: Column(
                                children: [
                                  const Spacer(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        S.of(context).comingSoonIn,
                                        style: AppTextStyles.semiBold20(context)
                                            .copyWith(
                                              color: AppColors.darkBlack,
                                              fontSize: 20.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      SizedBox(width: 4.w),
                                      SvgIcon(
                                        asset: AppAssets.logo,
                                        width: 80.sp,
                                        height: 36.94.sp,
                                        color: AppColors.primary,
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  CustomButton(
                                    onPressed: () => Navigator.pop(context),
                                    text: S.of(context).returnToHome,
                                    backgroundColor: AppColors.primary,
                                    textColor: AppColors.white,
                                    borderRadius: 12.r,
                                    height: 48.h,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),

                  // Extra space to prevent bottom navigation bar overlay overlap
                  SizedBox(height: 110.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
