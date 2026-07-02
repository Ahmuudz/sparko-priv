import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class TrainingDetailsInfoRow extends StatelessWidget {
  const TrainingDetailsInfoRow({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.sp),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140.sp,
            child: Text(
              title,
              textAlign: TextAlign.start,
              style: AppTextStyles.semiBold14(
                context,
              ).copyWith(color: AppColors.gray4, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(width: 12.sp),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyles.regular14(context).copyWith(
                color: AppColors.gray4,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
