import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_check_radio.dart';
import 'package:sparko/generated/l10n.dart';

class TaskEvaluationCard extends StatelessWidget {
  const TaskEvaluationCard({
    super.key,
    required this.isSubmitted,
    required this.taskId,
    this.evaluation,
  });

  final bool isSubmitted;
  final String taskId;
  final String? evaluation;

  String _getTaskRatingLabel(String id, BuildContext context) {
    final rawEvaluation = evaluation?.toLowerCase();
    if (rawEvaluation == 'excellent') return S.of(context).ratingExcellent;
    if (rawEvaluation == 'good') return S.of(context).ratingGood;
    if (rawEvaluation == 'needsimprovement') {
      return S.of(context).ratingNeedsImprovement;
    }
    if (id == '2' || id == '5') return S.of(context).ratingGood;
    if (id == '4') return S.of(context).ratingNeedsImprovement;
    return S.of(context).ratingExcellent;
  }

  Widget _buildEvaluationTile(
    BuildContext context,
    String label,
    int starCount,
    bool isSelected,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF34DEA7).withOpacity(0.08)
            : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF34DEA7).withOpacity(0.4)
              : const Color(0xFFE2E8F0),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomCheckRadio(
                isSelected: isSelected,
                size: 18,
                selectedColor: const Color(0xFF34DEA7),
                unselectedColor: const Color(0xFFCAD5E2),
              ),
              SizedBox(width: 12.w),
              Text(
                label,
                style: AppTextStyles.medium14(context).copyWith(
                  color: isSelected
                      ? AppColors.darkBlack
                      : AppColors.darkBlack.withOpacity(0.5),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              SizedBox(width: 8.w),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  starCount,
                  (index) => Icon(
                    Icons.star_rounded,
                    color: isSelected
                        ? const Color(0xFFFCD34D)
                        : const Color(0xFFA8B0BA),
                    size: 20.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ratingLabel = _getTaskRatingLabel(taskId, context);
    final hasEvaluation = evaluation != null && evaluation!.isNotEmpty;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.offWhite, width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).performanceEvaluationTitle,
                style: AppTextStyles.medium12(context).copyWith(
                  color: AppColors.darkBlack.withOpacity(0.5),
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (!hasEvaluation) ...[
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    S.of(context).notEvaluatedYet,
                    style: AppTextStyles.regular12(
                      context,
                    ).copyWith(color: AppColors.secondary),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 16.h),

          // Show choices
          Column(
            children: [
              _buildEvaluationTile(
                context,
                S.of(context).ratingExcellent,
                3,
                hasEvaluation && ratingLabel == S.of(context).ratingExcellent,
              ),
              SizedBox(height: 8.h),
              _buildEvaluationTile(
                context,
                S.of(context).ratingGood,
                2,
                hasEvaluation && ratingLabel == S.of(context).ratingGood,
              ),
              SizedBox(height: 8.h),
              _buildEvaluationTile(
                context,
                S.of(context).ratingNeedsImprovement,
                1,
                hasEvaluation &&
                    ratingLabel == S.of(context).ratingNeedsImprovement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
