import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/theme/app_colors.dart';

/// Custom Progress Bar Widget - displays segmented progress indicators
class CustomProgressBar extends StatelessWidget {
  const CustomProgressBar({
    super.key,
    required this.completedSteps,
    required this.totalSteps,
    this.activeColor = AppColors.primary,
    this.inactiveColor,
    this.height = AppSizes.segmentHeight,
    this.borderRadius = AppSizes.segmentRadius,
    this.spacing = 8,
  });

  final int completedSteps;
  final int totalSteps;
  final Color activeColor;
  final Color? inactiveColor;
  final double height;
  final double borderRadius;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final segments = <Widget>[];

    for (int i = 0; i < totalSteps; i++) {
      if (i > 0) {
        segments.add(SizedBox(width: spacing));
      }

      final isActive = i < completedSteps;
      segments.add(
        Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: isActive
                  ? activeColor
                  : (inactiveColor ?? activeColor.withOpacity(0.2)),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
      );
    }

    return Row(children: segments);
  }
}
