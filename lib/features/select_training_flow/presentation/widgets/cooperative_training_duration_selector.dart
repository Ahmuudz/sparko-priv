import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CooperativeTrainingDurationSelector extends StatelessWidget {
  const CooperativeTrainingDurationSelector({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int index = 0; index < options.length; index++) ...[
          Expanded(
            child: _DurationChip(
              label: options[index],
              isSelected: selectedIndex == index,
              onTap: () => onChanged(index),
            ),
          ),
          if (index != options.length - 1) SizedBox(width: AppSpacing.sm.sp),
        ],
      ],
    );
  }
}

class _DurationChip extends StatelessWidget {
  const _DurationChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color borderColor = isSelected ? AppColors.primary : AppColors.gray3;
    final Color backgroundColor = isSelected
        ? AppColors.primary.withOpacity(0.08)
        : AppColors.white;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          height: 44.sp,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 8.sp),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.medium14(context).copyWith(
              color: isSelected ? AppColors.primary : AppColors.darkBlack,
            ),
          ),
        ),
      ),
    );
  }
}
