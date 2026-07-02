import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Custom Dropdown Field Widget with PopupMenuButton
class CustomDropdownField extends StatelessWidget {
  const CustomDropdownField({
    super.key,
    required this.hint,
    required this.label,
    this.value,
    required this.items,
    required this.onSelected,
    this.borderRadius = AppSizes.inputBorderRadius,
    this.height = AppSizes.fieldHeight,
    this.borderColor = AppColors.gray3,
    this.enabledBackgroundColor = AppColors.white,
    this.errorText,
  });

  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onSelected;
  final double borderRadius;
  final double height;
  final Color borderColor;
  final Color enabledBackgroundColor;

  /// رسالة خطأ تحت الحقل (عربي)، تُعرض مع تمييز الإطار.
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.trim().isNotEmpty;
    final Color effectiveBorder = hasError
        ? Theme.of(context).colorScheme.error
        : borderColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: AppTextStyles.medium16(
              context,
            ).copyWith(color: AppColors.darkBlack),
          ),
        if (label.isNotEmpty) const SizedBox(height: AppSpacing.xs),
        LayoutBuilder(
          builder: (context, boxConstraints) {
            final double buttonWidth = boxConstraints.maxWidth;
            return PopupMenuButton<String>(
              offset: Offset(0, height + 8),
              constraints: BoxConstraints(
                minWidth: buttonWidth,
                maxWidth: buttonWidth,
              ),
              color: enabledBackgroundColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              onSelected: onSelected,
              itemBuilder: (context) => items
                  .map(
                    (item) => PopupMenuItem<String>(
                      value: item,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          item,
                          style: AppTextStyles.regular14(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              child: Container(
                height: height,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                decoration: BoxDecoration(
                  color: enabledBackgroundColor,
                  border: Border.all(color: effectiveBorder),
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        value == null || value!.isEmpty ? hint : value!,
                        style: AppTextStyles.medium14(context).copyWith(
                          color: value == null || value!.isEmpty
                              ? AppColors.darkBlack.withOpacity(0.5)
                              : AppColors.darkBlack,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.gray4,
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            errorText!,
            style: AppTextStyles.regular12(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }
}
