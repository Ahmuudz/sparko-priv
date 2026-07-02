import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CooperativeTrainingInputField extends StatelessWidget {
  const CooperativeTrainingInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.onTap,
    this.value,
    this.icon = Icons.keyboard_arrow_left_rounded,
    this.errorText,
  });

  final String label;
  final String hint;
  final String? value;
  final VoidCallback onTap;
  final IconData icon;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final bool hasValue = value != null && value!.trim().isNotEmpty;
    final bool hasError = errorText != null && errorText!.trim().isNotEmpty;

    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final IconData effectiveIcon = icon == Icons.keyboard_arrow_left_rounded
        ? (isRtl ? Icons.keyboard_arrow_left_rounded : Icons.keyboard_arrow_right_rounded)
        : icon;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          textAlign: TextAlign.start,
          style: AppTextStyles.semiBold13(
            context,
          ).copyWith(color: AppColors.darkBlack),
        ),
        SizedBox(height: AppSpacing.xs.sp),
        Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(16.r),
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
              decoration: BoxDecoration(
                border: Border.all(
                  color: hasError ? AppColors.error : AppColors.gray3,
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue ? value! : hint,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.medium14(context).copyWith(
                        color: hasValue ? AppColors.darkBlack : AppColors.gray4,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.md.sp),
                  Icon(effectiveIcon, color: AppColors.gray4, size: 20.sp),
                ],
              ),
            ),
          ),
        ),
        if (hasError) ...[
          SizedBox(height: AppSpacing.xs.sp),
          Text(
            errorText!,
            textAlign: TextAlign.start,
            style: AppTextStyles.regular12(
              context,
            ).copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }
}
