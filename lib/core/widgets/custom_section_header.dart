import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Section Header Widget - displays title and subtitle for form sections
class SectionHeaderWidget extends StatelessWidget {
  const SectionHeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleColor = AppColors.darkBlack,
    this.subtitleColor = const Color(0xFF667085),
    this.bottomPadding = AppSpacing.xxl,
  });

  final String title;
  final String subtitle;
  final Color titleColor;
  final Color subtitleColor;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.semiBold24(context).copyWith(color: titleColor),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          style: AppTextStyles.regular14(
            context,
          ).copyWith(color: subtitleColor),
        ),
        SizedBox(height: bottomPadding),
      ],
    );
  }
}
