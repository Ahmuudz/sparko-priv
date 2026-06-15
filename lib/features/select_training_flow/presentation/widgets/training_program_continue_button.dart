import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/constants/app_strings.dart';

class TrainingProgramContinueButton extends StatelessWidget {
  const TrainingProgramContinueButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      height: 48.sp,
      backgroundColor: AppColors.primary,
      borderRadius: 12.sp,
      onPressed: onPressed,
      text: AppStrings.buttonContinue,
      textStyle: AppTextStyles.semiBold16(context).copyWith(
        color: AppColors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
