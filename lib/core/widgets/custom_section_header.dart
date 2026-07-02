import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

/// Section Header Widget - displays title and subtitle for form sections
class SectionHeaderWidget extends StatelessWidget {
  const SectionHeaderWidget({
    super.key,
    this.showLogo = true,
    required this.title,
    required this.subtitle,
    this.titleColor = AppColors.darkBlack,
    this.subtitleColor = const Color(0xFF667085),
    this.bottomPadding = AppSpacing.xxl,
    this.showSubtitle = true,
    this.logoColor = AppColors.primary,
  });

  final String title;
  final String subtitle;
  final Color titleColor;
  final Color subtitleColor;
  final double bottomPadding;
  final bool showLogo;
  final bool showSubtitle;
  final Color? logoColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: AppTextStyles.semiBold24(
                context,
              ).copyWith(color: titleColor),
            ),
            if (showLogo) ...[
              SvgIcon(
                asset: AppAssets.logo,
                width: 85.9.sp,
                height: 40.sp,
                color: logoColor,
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        if (showSubtitle) ...[
          Text(
            subtitle,
            style: AppTextStyles.regular14(
              context,
            ).copyWith(color: subtitleColor),
          ),
        ],
        SizedBox(height: bottomPadding),
      ],
    );
  }
}
