import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.borderRadius,
    this.height,
  });

  final VoidCallback onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? borderRadius;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height ?? 48.sp,
      child: ElevatedButton(
        style:
            ElevatedButton.styleFrom(
              backgroundColor: backgroundColor ?? AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 12),
              ),
              elevation: 0,
              padding: EdgeInsets.zero,
              shadowColor: Colors.transparent
            ).copyWith(
              overlayColor: MaterialStateProperty.resolveWith<Color?>(
                (states) => Colors.transparent,
              ),
            ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16.sp,
            height: 1.5,
            color: textColor ?? AppColors.white,
          ).merge(textStyle),
        ),
      ),
    );
  }
}
