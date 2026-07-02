import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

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
    this.leadingIcon,
    this.iconSize,
    this.iconColor,
    this.iconGap,
    this.borderColor,
    this.borderWidth,
    this.icon,
  });

  final VoidCallback onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? borderRadius;
  final double? height;
  final IconData? leadingIcon;
  final double? iconSize;
  final Color? iconColor;
  final double? iconGap;
  final Color? borderColor;
  final double? borderWidth;
  final IconData? icon;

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
                side: borderColor != null
                    ? BorderSide(color: borderColor!, width: borderWidth ?? 1)
                    : BorderSide.none,
              ),
              elevation: 0,
              padding: EdgeInsets.zero,
              shadowColor: AppColors.white.withOpacity(0),
            ).copyWith(
              overlayColor: MaterialStateProperty.resolveWith<Color?>(
                (states) => AppColors.white.withOpacity(0),
              ),
            ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[
              Icon(
                leadingIcon,
                size: iconSize ?? 20,
                color: iconColor ?? textColor ?? AppColors.white,
              ),
              SizedBox(width: iconGap ?? 12),
            ],
            Text(
              text,
              style: AppTextStyles.medium14(context)
                  .copyWith(
                    fontSize: 16.sp,
                    height: 1.5,
                    color: textColor ?? AppColors.white,
                  )
                  .merge(textStyle),
            ),
            if (icon != null) ...[
              SizedBox(width: iconGap ?? 12),
              Icon(
                icon,
                size: iconSize ?? 20,
                color: iconColor ?? textColor ?? AppColors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
