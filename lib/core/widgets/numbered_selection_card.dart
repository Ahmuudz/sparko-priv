import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class NumberedSelectionCard extends StatelessWidget {
  const NumberedSelectionCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.index,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final int index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.gray3, width: 1),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // drag handle
            Container(
              width: 36.sp,
              height: 36.sp,
              decoration: BoxDecoration(
                color: AppColors.gray3,
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(color: AppColors.gray3, width: 1),
              ),
              child: Center(
                child: Text(
                  index.toString(),
                  style: AppTextStyles.semiBold13(
                    context,
                  ).copyWith(color: AppColors.darkBlack),
                ),
              ),
            ),

            // main texts (RTL-aligned)
            SizedBox(width: 12.sp),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.semiBold13(
                      context,
                    ).copyWith(color: AppColors.darkBlack),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 6.h),
                    Text(
                      subtitle!,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.regular11(
                        context,
                      ).copyWith(color: AppColors.gray4),
                    ),
                  ],
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.only(right: 12.sp),
              child: SvgIcon(
                asset: 'assets/icons/sort.svg',
                height: 20.sp,
                width: 20.sp,
                color: AppColors.gray4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
