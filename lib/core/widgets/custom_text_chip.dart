import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CustomTextChip extends StatelessWidget {
  const CustomTextChip({
    super.key,
    required this.label,
    this.backgroundColor = const Color.fromARGB(168, 242, 244, 247),
    this.textColor = AppColors.gray4,
    this.padding,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 16.sp, vertical: 8.sp),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: AppTextStyles.regular12(
          context,
        ).copyWith(color: textColor, height: 1.2),
      ),
    );
  }
}
