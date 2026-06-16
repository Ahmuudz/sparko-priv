import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({
    super.key,
    required this.onTrainingPressed,
    required this.onCommunityPressed,
    required this.onExcusesPressed,
    required this.onCvPressed,
    required this.onDevelopmentProgramsPressed,
  });

  final VoidCallback onTrainingPressed;
  final VoidCallback onCommunityPressed;
  final VoidCallback onExcusesPressed;
  final VoidCallback onCvPressed;
  final VoidCallback onDevelopmentProgramsPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Section Title (RTL Right-aligned / LTR Left-aligned)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                S.of(context).servicesAndFeatures,
                style: AppTextStyles.semiBold14(context).copyWith(
                  color: AppColors.darkBlack,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                "Sparko.",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 12.h),

          // Action Item 1 (Full Width Top Card): Opportunities
          _buildActionItem(
            context: context,
            label: S.of(context).quickActionOpportunities,
            asset: AppAssets.work,
            onPressed: onTrainingPressed,
          ),
          SizedBox(height: 12.h),

          // Row 2: "الاعتذارات" (Right) & "إنشاء السيرة الذاتية" (Left)
          Row(
            children: [
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionExcuses,
                  asset: AppAssets.calender,
                  onPressed: onExcusesPressed,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionCreateCv,
                  asset: AppAssets.academiconsCv,
                  onPressed: onCvPressed,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // Row 3: "المجتمع" (Right) & "برامج التطوير المساندة" (Left)
          Row(
            children: [
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionCommunity,
                  asset: AppAssets.profile2user,
                  onPressed: onCommunityPressed,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionDevelopmentPrograms,
                  asset: AppAssets.lineiconsHandshake,
                  onPressed: onDevelopmentProgramsPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem({
    required BuildContext context,
    required String label,
    required String asset,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: AppColors.offWhite,
            width: 1.w,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon yellow circle wrapper
            Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.08), // Yellow tint
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgIcon(
                  asset: asset,
                  width: 22.w,
                  height: 22.h,
                  color: AppColors.warning, // Yellow icon color
                ),
              ),
            ),
            
            SizedBox(height: 8.h),
            
            // Text Label
            Text(
              label,
              style: AppTextStyles.medium12(context).copyWith(
                color: AppColors.darkBlack,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
