import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CustomSelectionCard extends StatelessWidget {
  const CustomSelectionCard({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.subtitle,
    this.height,
    this.width,
    this.padding,
    this.borderRadius,
    this.selectedBackgroundColor = const Color(0xFFFFE6D9),
    this.unselectedBackgroundColor = AppColors.white,
    this.selectedBorderColor = AppColors.primary,
    this.unselectedBorderColor = AppColors.gray3,
    this.borderWidth = 1,
    this.selectedTitleColor = AppColors.primary,
    this.unselectedTitleColor = AppColors.darkBlack,
    this.selectedSubtitleColor,
    this.unselectedSubtitleColor = AppColors.gray4,
    this.titleStyle,
    this.subtitleStyle,
    this.checkCircleSize = 24,
    this.checkIconSize = 16,
    this.checkIconColor = Colors.white,
    this.selectedCheckColor = AppColors.primary,
    this.unselectedCheckBorderColor = const Color(0xFFD0D5DD),
    this.checkBorderWidth = 1.5,
    this.spacingAfterCheck = AppSpacing.sm,
    this.spacingAfterTitle = AppSpacing.xxs,
  });

  final String title;
  final String? subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  // Size
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  // Container colors
  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;
  final double borderWidth;

  // Text colors
  final Color selectedTitleColor;
  final Color unselectedTitleColor;
  final Color? selectedSubtitleColor;
  final Color unselectedSubtitleColor;

  // Text styles
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  // Check circle
  final double checkCircleSize;
  final double checkIconSize;
  final Color checkIconColor;
  final Color selectedCheckColor;
  final Color unselectedCheckBorderColor;
  final double checkBorderWidth;

  // Spacing
  final double spacingAfterCheck;
  final double spacingAfterTitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 70.sp,
        width: width,
        padding: padding ?? EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: isSelected
              ? selectedBackgroundColor == const Color(0xFFFFE6D9) 
                  ? AppColors.primary.withOpacity(0.08) 
                  : selectedBackgroundColor
              : unselectedBackgroundColor,
          border: Border.all(
            color: isSelected ? selectedBorderColor : unselectedBorderColor,
            width: borderWidth,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: (titleStyle ?? AppTextStyles.semiBold13(context)).copyWith(
                      color: isSelected ? selectedTitleColor : unselectedTitleColor,
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: spacingAfterTitle),
                    Text(
                      subtitle!,
                      style: (subtitleStyle ?? AppTextStyles.regular11(context))
                          .copyWith(
                            color: isSelected
                                ? (selectedSubtitleColor ??
                                      selectedTitleColor.withOpacity(0.7))
                                : unselectedSubtitleColor,
                          ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 10.sp),
            Container(
              width: checkCircleSize,
              height: checkCircleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? selectedCheckColor : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? selectedCheckColor
                      : unselectedCheckBorderColor,
                  width: checkBorderWidth,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.check,
                  size: checkIconSize,
                  color: isSelected 
                      ? checkIconColor 
                      : unselectedCheckBorderColor.withOpacity(0.6),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
