import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class RejectionReasonChip extends StatelessWidget {
  const RejectionReasonChip({
    super.key,
    required this.text,
    this.backgroundColor = const Color(0xFFFFF1F1),
    this.textColor = AppColors.error,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.medium12(
          context,
        ).copyWith(color: textColor, height: 1.2),
      ),
    );
  }
}
