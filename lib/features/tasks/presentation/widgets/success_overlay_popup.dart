import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/generated/l10n.dart';

class SuccessOverlayPopup extends StatelessWidget {
  const SuccessOverlayPopup({
    super.key,
    required this.show,
    this.title,
    this.subtitle,
  });

  final bool show;
  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();

    return Container(
      color: Colors.black.withOpacity(0.4),
      child: Center(
        child: Container(
          width: 320.w,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(32.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                AppAssets.sparkoBrand,
                width: 200.w,
                height: 166.h,
              ),
              SizedBox(height: 16.h),
              Text(
                title ?? S.of(context).submittedSuccessfully,
                textAlign: TextAlign.center,
                style: AppTextStyles.semiBold20(context).copyWith(
                  color: AppColors.darkBlack,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 8.h),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.medium16(context).copyWith(
                    color: AppColors.darkBlack.withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
