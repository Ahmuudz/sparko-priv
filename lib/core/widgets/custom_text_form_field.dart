import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
    this.borderRadius = AppSizes.inputBorderRadius,
    this.textInputAction,
    this.onFieldSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.errorText,
    this.showIcon = true,
    this.readOnly = false,
    this.textColor,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final double borderRadius;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? errorText;
  final bool showIcon;
  final bool readOnly;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: AppTextStyles.semiBold13(
              context,
            ).copyWith(color: AppColors.darkBlack),
          ),
        if (label.isNotEmpty) const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          validator: validator,
          obscureText: obscureText,
          textAlign: TextAlign.right,
          style: textColor != null
              ? AppTextStyles.medium14(context).copyWith(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                )
              : null,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          onFieldSubmitted: onFieldSubmitted,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            error: errorText != null
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.error,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          errorText!,
                          style: AppTextStyles.medium11(
                            context,
                          ).copyWith(color: AppColors.error),
                        ),
                      ),
                    ],
                  )
                : null,
            hintStyle: AppTextStyles.medium14(
              context,
            ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: AppSpacing.fieldContentPadding,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: errorText != null ? AppColors.error : AppColors.gray3,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}
