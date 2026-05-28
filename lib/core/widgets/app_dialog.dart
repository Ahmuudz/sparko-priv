import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Reusable Custom Dialog for the entire application.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.message,
    this.subtitle,
    this.icon,
    this.actions,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
  });

  final String message;
  final String? subtitle;
  final Widget? icon;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 40.w),
      elevation: 0,
      child: Container(
        padding: padding ?? EdgeInsets.symmetric(vertical: 36.h, horizontal: 24.w),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.white,
          borderRadius: BorderRadius.circular(borderRadius ?? 32.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) ...[
              icon!,
              SizedBox(height: 24.h),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.semiBold20(context).copyWith(
                color: AppColors.slateBlack,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (subtitle != null) ...[
              SizedBox(height: 12.h),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: AppTextStyles.regular14(context).copyWith(
                  color: AppColors.gray4,
                  height: 1.5,
                ),
              ),
            ],
            if (actions != null && actions!.isNotEmpty) ...[
              SizedBox(height: 28.h),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: actions!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
