import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class CooperativeTrainingUploadTile extends StatelessWidget {
  const CooperativeTrainingUploadTile({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
    required this.icon,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final String icon;

  @override
  Widget build(BuildContext context) {
    final effectiveSubtitle = subtitle ?? S.of(context).pressToAddFile;
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.gray3),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Container(
                width: 42.sp,
                height: 42.sp,
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgIcon(asset: icon, width: 24.sp, height: 24.sp),
                ),
              ),
              SizedBox(width: 12.sp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.semiBold14(
                        context,
                      ).copyWith(color: AppColors.darkBlack),
                    ),
                    SizedBox(height: 4.sp),
                    Text(
                      effectiveSubtitle,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
