import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class StatItemWidget extends StatelessWidget {
  const StatItemWidget({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppTextStyles.semiBold20(
            context,
          ).copyWith(fontWeight: FontWeight.bold, color: AppColors.darkBlack),
        ),
        SizedBox(height: 4.sp),
        Text(
          label,
          style: AppTextStyles.regular12(
            context,
          ).copyWith(color: AppColors.darkBlack.withOpacity(0.6)),
        ),
      ],
    );
  }
}
