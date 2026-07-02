import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_state.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/generated/l10n.dart';

class DayEvaluationScreen extends StatelessWidget {
  const DayEvaluationScreen({
    super.key,
    required this.dayName,
    required this.date,
    this.isEvaluated = false,
  });

  final String dayName;
  final String date;
  final bool isEvaluated;

  Map<String, dynamic> _getTaskRatingInfo(String? ratingRaw, BuildContext context) {
    if (ratingRaw == null || ratingRaw.isEmpty) {
      return {
        'stars': 3,
        'ratingText': '',
        'isEvaluated': false,
      };
    }
    final cleanRating = ratingRaw.trim().toLowerCase();
    if (cleanRating == 'excellent' || cleanRating == '3') {
      return {
        'stars': 3,
        'ratingText': S.of(context).ratingExcellent,
        'isEvaluated': true,
      };
    } else if (cleanRating == 'good' || cleanRating == '2') {
      return {
        'stars': 2,
        'ratingText': S.of(context).ratingGood,
        'isEvaluated': true,
      };
    } else if (cleanRating == 'needsimprovement' || cleanRating == '1') {
      return {
        'stars': 1,
        'ratingText': S.of(context).ratingNeedsImprovement,
        'isEvaluated': true,
      };
    } else {
      return {
        'stars': 3,
        'ratingText': ratingRaw,
        'isEvaluated': true,
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final String cleanDayName = dayName.replaceAll(RegExp(r'مهام يوم\s*'), '');

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: BlocBuilder<DayTimelineCubit, DayTimelineState>(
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
                        state.errorMessage ?? 'تعذر تحميل تفاصيل التقييم.',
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
              final bool hasEvaluation = evaluation != null;

              bodyContent = ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 24.h),
                children: [
                  // List of evaluated task items
                  ...tasksList.map((timelineTask) {
                    final ratingInfo = _getTaskRatingInfo(timelineTask.rating, context);
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _buildEvaluationTaskTile(
                        context,
                        title: timelineTask.title,
                        stars: ratingInfo['stars'] as int,
                        ratingText: ratingInfo['ratingText'] as String,
                        isEvaluated: ratingInfo['isEvaluated'] as bool,
                      ),
                    );
                  }),

                  SizedBox(height: 4.h),

                  // Feedback container card
                  Container(
                    width: double.infinity,
                    height: 104.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 13.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.offWhite, width: 1.w),
                    ),
                    alignment: Alignment.topRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).feedbackTitle,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: const Color(0xFF64748B),
                            fontSize: 12.sp,
                          ),
                        ),
                        if (hasEvaluation && evaluation.generalFeedback.isNotEmpty) ...[
                          SizedBox(height: 8.h),
                          Text(
                            evaluation.generalFeedback,
                            style: AppTextStyles.regular14(context).copyWith(
                              color: AppColors.darkBlack,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Supervision Info Container
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(color: AppColors.offWhite, width: 1.w),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Direct Supervisor Input Field (Read-only styled)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).directSupervisor,
                              style: AppTextStyles.regular14(context).copyWith(
                                color: AppColors.darkBlack,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Container(
                              width: double.infinity,
                              height: 48.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: AppColors.offWhite,
                                  width: 1.w,
                                ),
                              ),
                              alignment: Alignment.centerRight,
                              child: Text(
                                hasEvaluation && evaluation.supervisorName.isNotEmpty
                                    ? evaluation.supervisorName
                                    : S.of(context).directSupervisor,
                                style: AppTextStyles.regular14(context).copyWith(
                                  color: hasEvaluation && evaluation.supervisorName.isNotEmpty
                                      ? AppColors.darkBlack
                                      : AppColors.darkBlack.withOpacity(0.4),
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20.h),

                        // Evaluation Participant Input Field (Read-only styled)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).evaluationParticipant,
                              style: AppTextStyles.regular14(context).copyWith(
                                color: AppColors.darkBlack,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Container(
                              width: double.infinity,
                              height: 48.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: AppColors.offWhite,
                                  width: 1.w,
                                ),
                              ),
                              alignment: Alignment.centerRight,
                              child: Text(
                                hasEvaluation && evaluation.evaluatorName.isNotEmpty
                                    ? evaluation.evaluatorName
                                    : S.of(context).evaluationParticipant,
                                style: AppTextStyles.regular14(context).copyWith(
                                  color: hasEvaluation && evaluation.evaluatorName.isNotEmpty
                                      ? AppColors.darkBlack
                                      : AppColors.darkBlack.withOpacity(0.4),
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
                            "${S.of(context).evaluationDetailsTitle}، $cleanDayName ",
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

                // Scrollable content
                Expanded(child: bodyContent),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildEvaluationTaskTile(
    BuildContext context, {
    required String title,
    required int stars,
    required String ratingText,
    required bool isEvaluated,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 17.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.offWhite, width: 1.w),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.semiBold14(context).copyWith(
                color: AppColors.darkBlack,
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.start,
            ),
          ),
          // Left side: Rating description and stars (in RTL, this shows on the left/end)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (ratingText.isNotEmpty) ...[
                Text(
                  ratingText,
                  style: AppTextStyles.regular14(context).copyWith(
                    color: AppColors.darkBlack.withOpacity(0.5),
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(width: 8.w),
              ],

              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  stars,
                  (index) => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2.w),
                    child: Icon(
                      Icons.star_rounded,
                      color: isEvaluated
                          ? const Color(0xFFFCD34D)
                          : const Color(0xFFA8B0BA),
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
