import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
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

  List<Map<String, dynamic>> _getTasksEvaluationData(BuildContext context) {
    return [
      {
        'id': '1',
        'title': S.of(context).task1Title,
        'stars': 3,
        'ratingText': S.of(context).ratingExcellent,
      },
      {
        'id': '2',
        'title': S.of(context).task2Title,
        'stars': 2,
        'ratingText': S.of(context).ratingGood,
      },
      {
        'id': '3',
        'title': S.of(context).task3Title,
        'stars': 3,
        'ratingText': S.of(context).ratingExcellent,
      },
      {
        'id': '4',
        'title': S.of(context).task4Title,
        'stars': 1,
        'ratingText': S.of(context).ratingNeedsImprovement,
      },
      {
        'id': '5',
        'title': S.of(context).task5Title,
        'stars': 2,
        'ratingText': S.of(context).ratingGood,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final evaluationData = _getTasksEvaluationData(context);
    final String cleanDayName = dayName.replaceAll(RegExp(r'مهام يوم\s*'), '');

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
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
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 24.h),
                children: [
                  // List of evaluated task items
                  ...evaluationData.map((data) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _buildEvaluationTaskTile(
                        context,
                        title: data['title'] as String,
                        stars: isEvaluated ? (data['stars'] as int) : 3,
                        ratingText: isEvaluated ? (data['ratingText'] as String) : "",
                        isEvaluated: isEvaluated,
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
                    child: Text(
                      S.of(context).feedbackTitle,
                      style: AppTextStyles.medium12(context).copyWith(
                        color: const Color(0xFF64748B),
                        fontSize: 12.sp,
                      ),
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
                                S.of(context).directSupervisor,
                                style: AppTextStyles.regular14(context)
                                    .copyWith(
                                      color: AppColors.darkBlack.withOpacity(
                                        0.4,
                                      ),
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
                                S.of(context).evaluationParticipant,
                                style: AppTextStyles.regular14(context)
                                    .copyWith(
                                      color: AppColors.darkBlack.withOpacity(
                                        0.4,
                                      ),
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
              ),
            ),
          ],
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
