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

    String _initials(String text) {
      final List<String> parts = text.trim().split(RegExp(r'\s+'));
      if (parts.isEmpty) return '';
      if (parts.length == 1)
        return parts.first.characters.take(2).toString().toUpperCase();
      return (parts[0].characters.first + parts[1].characters.first)
          .toUpperCase();
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(14.sp),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 48.sp,
                    height: 48.sp,
                    decoration: BoxDecoration(
                       color: AppColors.offWhite,
                       borderRadius: BorderRadius.circular(12.r),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initials(option.title),
                      style: AppTextStyles.semiBold14(context).copyWith(
                        color: AppColors.darkBlack,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  // Title and subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          option.title,
                          textAlign: TextAlign.start,
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.darkBlack,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 6.sp),
                        Text(
                          option.description,
                          textAlign: TextAlign.start,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: AppColors.darkBlack.withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Avatar / company initials
                  SizedBox(width: AppSpacing.sm.sp),

                  // Selection checkbox
                  CustomCheckRadio(
                    isSelected: isSelected,
                    size: 22,
                    selectedColor: AppColors.primary,
                  ),
                ],
              ),

              SizedBox(height: 12.sp),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (option.chips.isNotEmpty)
                    CustomTextChip(label: option.chips.first),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16.sp,
                        color: AppColors.gray4,
                      ),
                      SizedBox(width: 6.sp),
                      Text(
                        Localizations.localeOf(context).languageCode == 'ar'
                            ? 'الرياض، السعودية'
                            : 'Riyadh, Saudi Arabia',
                        style: AppTextStyles.medium12(
                          context,
                        ).copyWith(color: AppColors.darkBlack.withOpacity(0.6)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
