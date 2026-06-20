import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/constants/app_assets.dart';

class FieldTrainingOpportunityAlert extends StatelessWidget {
  const FieldTrainingOpportunityAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 13.sp, vertical: 9.sp),
      decoration: BoxDecoration(
        color: AppColors.warning.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.warning,
          width: 1.sp,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 32.sp,
            height: 32.sp,
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.2),
              borderRadius: BorderRadius.circular(100.r),
            ),
            alignment: Alignment.center,
            child: SvgIcon(
              asset: AppAssets.lightBulb,
              width: 16.sp,
              height: 16.sp,
              color: AppColors.warning,
            ),
          ),
          SizedBox(width: 8.sp),
          Expanded(
            child: Text(
              'إختر من بين فرص التدريب الميداني المتاحة لك، وسيتم إشعارك بنتيجة الترشيح بعد مراجعة الجهة.',
              textAlign: TextAlign.start,
              style: AppTextStyles.medium12(context).copyWith(
                color: AppColors.warning,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
