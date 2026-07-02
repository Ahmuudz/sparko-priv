import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_check_radio.dart';
import 'package:sparko/core/widgets/custom_text_chip.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

class TrainingProgramOption {
  const TrainingProgramOption({
    required this.title,
    required this.description,
    required this.icon,
    required this.programType,
    this.chips = const <String>[],
  });

  final String title;
  final String description;
  final String icon;
  final TrainingProgramType programType;
  final List<String> chips;
}

class TrainingProgramOptionCard extends StatelessWidget {
  const TrainingProgramOptionCard({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final TrainingProgramOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color borderColor = isSelected
        ? AppColors.primary
        : AppColors.offWhite;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(13.sp),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: borderColor, width: 1.sp),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Row: Checkmark (left/end), Title (middle), Icon Box (right/start)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 40.sp,
                    height: 40.sp,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    alignment: Alignment.center,
                    child: SvgIcon(
                      asset: option.icon,
                      width: 20.sp,
                      height: 20.sp,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  Expanded(
                    child: Text(
                      option.title,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.semiBold14(context).copyWith(
                        color: AppColors.darkBlack,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  CustomCheckRadio(
                    isSelected: isSelected,
                    size: 24,
                    selectedColor: AppColors.primary,
                    unselectedColor: AppColors.gray3,
                  ),
                ],
              ),
              SizedBox(height: 8.sp),
              // Middle: Description
              Text(
                option.description,
                textAlign: TextAlign.start,
                style: AppTextStyles.medium12(context).copyWith(
                  color: AppColors.darkBlack.withOpacity(0.5),
                  height: 1.5,
                ),
              ),
              SizedBox(height: 8.sp),
              // Bottom Row: Chips
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: _buildChips(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildChips(BuildContext context) {
    final List<Widget> widgets = [];
    for (int i = 0; i < option.chips.length; i++) {
      widgets.add(
        CustomTextChip(
          label: option.chips[i],
          backgroundColor: AppColors.darkBlack.withOpacity(0.05),
          textColor: AppColors.darkBlack.withOpacity(0.5),
          padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 4.sp),
        ),
      );
      if (i < option.chips.length - 1) {
        widgets.add(SizedBox(width: 12.sp));
      }
    }
    return widgets;
  }
}
