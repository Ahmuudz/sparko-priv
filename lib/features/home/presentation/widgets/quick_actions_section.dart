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
  });

  final VoidCallback onTrainingPressed;
  final VoidCallback onCommunityPressed;
  final VoidCallback onExcusesPressed;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title (RTL Right-aligned)
          Text(
            S.of(context).quickActionsTitle,
            style: AppTextStyles.semiBold14(context).copyWith(
              color: AppColors.darkBlack,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          SizedBox(height: 12.h),

          // Action Items Row (RTL: right-to-left)
          Row(
            children: [
              // Right Item: الاعتذارات (Excuses/Absences, first child, goes to right in RTL)
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionExcuses,
                  asset: AppAssets.calender,
                  onPressed: onExcusesPressed,
                ),
              ),
              SizedBox(width: 10.w),

              // Middle Item: المجتمع (Community)
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionCommunity,
                  asset: AppAssets.profile2user,
                  onPressed: onCommunityPressed,
                ),
              ),
              SizedBox(width: 10.w),

              // Left Item: فرص التدريب الميداني (Field Training, last child, goes to left in RTL)
              Expanded(
                child: _buildActionItem(
                  context: context,
                  label: S.of(context).quickActionOpportunities,
                  asset: AppAssets.work,
                  onPressed: onTrainingPressed,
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
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.h),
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
                fontSize: 11.sp,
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
