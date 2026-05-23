import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_check_radio.dart';
import 'package:sparko/core/widgets/custom_text_chip.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class TrainingProgramOption {
  const TrainingProgramOption({
    required this.title,
    required this.description,
    required this.icon,
    this.chips = const <String>[],
  });

  final String title;
  final String description;
  final String icon;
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
    final Color borderColor = isSelected ? AppColors.primary : AppColors.gray3;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Column(
            children: [
              Row(
                textDirection: TextDirection.rtl,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(12.sp),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: SvgIcon(
                      asset: option.icon,
                      color: AppColors.primary,
                      width: 24.sp,
                      height: 24.sp,
                    ),
                  ),

                  SizedBox(width: AppSpacing.md.sp),

                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            option.title,
                            textAlign: TextAlign.right,
                            style: AppTextStyles.semiBold14(context).copyWith(
                              color: AppColors.darkBlack,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),

                        SizedBox(width: AppSpacing.sm.sp),

                        CustomCheckRadio(
                          isSelected: isSelected,
                          size: 22,
                          selectedColor: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.sp),

              Text(
                option.description,
                textAlign: TextAlign.right,
                style: AppTextStyles.medium12(
                  context,
                ).copyWith(color: AppColors.darkBlack.withOpacity(0.55)),
              ),

              if (option.chips.isNotEmpty) ...[
                SizedBox(height: 12.sp),
                Align(
                  alignment: Alignment.centerRight,
                  child: Wrap(
                    alignment: WrapAlignment.start,
                    textDirection: TextDirection.rtl,
                    spacing: 10.sp,
                    runSpacing: 10.sp,
                    children: option.chips
                        .map((chip) => CustomTextChip(label: chip))
                        .toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
