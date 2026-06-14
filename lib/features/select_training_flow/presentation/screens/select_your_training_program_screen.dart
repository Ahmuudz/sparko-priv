import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/constants/app_strings.dart';

import '../widgets/training_program_option_card.dart';

class SelectYourTrainingProgramScreen extends StatefulWidget {
  const SelectYourTrainingProgramScreen({super.key});

  @override
  State<SelectYourTrainingProgramScreen> createState() =>
      _SelectYourTrainingProgramScreenState();
}

class _SelectYourTrainingProgramScreenState
    extends State<SelectYourTrainingProgramScreen> {
  final List<TrainingProgramOption> _options = [
    TrainingProgramOption(
      title: AppStrings.trainingOptionCooperativeTitle,
      description: AppStrings.trainingOptionCooperativeDescription,
      icon: AppAssets.graduationCap,
      chips: AppStrings.trainingOptionCooperativeChips,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionInternshipTitle,
      description: AppStrings.trainingOptionInternshipDescription,
      icon: AppAssets.stethoscope,
      chips: AppStrings.trainingOptionInternshipChips,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionQualificationTitle,
      description: AppStrings.trainingOptionQualificationDescription,
      icon: AppAssets.bookAlt,
      chips: AppStrings.trainingOptionQualificationChips,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionVocationalTitle,
      description: AppStrings.trainingOptionVocationalDescription,
      icon: AppAssets.briefcase,
      chips: AppStrings.trainingOptionVocationalChips,
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
          child: Center(
            child: SizedBox(
              width: 398.sp,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: AppSpacing.xxl.sp),

                  // Page title (matches Figma frame)
                  Text(
                    'اختر مسارك التدريبي',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.semiBold20(context).copyWith(
                      color: AppColors.darkBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.sp),

                  // Options list
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int index = 0; index < _options.length; index++) ...[
                        TrainingProgramOptionCard(
                          option: _options[index],
                          isSelected: _selectedIndex == index,
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        ),
                        if (index != _options.length - 1) SizedBox(height: 16.sp),
                      ],
                    ],
                  ),

                  SizedBox(height: 28.sp),

                  // Primary action button (matches Figma color/size)
                  CustomButton(
                    height: 48.sp,
                    backgroundColor: AppColors.primary,
                    borderRadius: 12.sp,
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.cooperativeTrainingRoute,
                        arguments: _options[_selectedIndex].title,
                      );
                    },
                    text: AppStrings.buttonContinue,
                    textStyle: AppTextStyles.semiBold16(
                      context,
                    ).copyWith(color: AppColors.white),
                    icon: Icons.arrow_forward,
                    iconSize: 20.sp,
                  ),

                  SizedBox(height: 20.sp),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
