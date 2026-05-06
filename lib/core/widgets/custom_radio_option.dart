import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CustomRadioOption extends StatelessWidget {
  const CustomRadioOption({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.selectedBackgroundColor = const Color(0xFFFFE6D9),
    this.selectedBorderColor = AppColors.primary,
    this.unselectedBorderColor = AppColors.gray3,
    this.selectedTextColor = AppColors.primary,
    this.unselectedTextColor = AppColors.darkBlack,
    this.borderRadius = 12,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedBackgroundColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: isSelected ? selectedBackgroundColor : AppColors.white,
          border: Border.all(
            color: isSelected ? selectedBorderColor : unselectedBorderColor,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.semiBold16(context).copyWith(
                  color: isSelected ? selectedTextColor : unselectedTextColor,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? selectedBorderColor : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? selectedBorderColor
                      : const Color(0xFFD0D5DD),
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(Icons.check, size: 16, color: Colors.white),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
