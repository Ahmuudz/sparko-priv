import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

/// Centralized and reusable Custom Warning / Informative Card widget.
class CustomWarningCard extends StatelessWidget {
  const CustomWarningCard({
    super.key,
    required this.title,
    this.iconColor = const Color(0xFFDBD300),
    this.textColor = const Color(0xFFDBD300),
    this.backgroundColor = const Color(0x14DBD300), // #DBD300 with 8% opacity
    this.borderColor = const Color(0xFFFDE047),
    this.iconAsset = AppAssets.lightBulb,
  });

  /// The main message text to display.
  final String title;

  /// Custom color for the icon. Defaults to warning yellow.
  final Color iconColor;

  /// Custom color for the text message. Defaults to warning yellow.
  final Color textColor;

  /// Background color of the card. Defaults to warning yellow bg.
  final Color backgroundColor;

  /// Border color of the card. Defaults to soft yellow.
  final Color borderColor;

  /// SVG asset path for the icon inside the card. Defaults to lightBulb.
  final String iconAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: borderColor,
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circular Icon Container with light bulb SVG
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgIcon(
                asset: iconAsset,
                color: iconColor,
                width: 20.w,
                height: 20.h,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          // Text explanation
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.medium12(context).copyWith(
                color: textColor,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
