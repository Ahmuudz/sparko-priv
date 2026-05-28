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
  static const List<TrainingProgramOption> _options = [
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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: AppSpacing.lg.sp),
                const CustomAppBar(
                  showBackButton: true,
                  rightArrow: false,
                  showLogo: false,
                  title: AppStrings.customAppBarStartChoosingTitle,
                ),
                SizedBox(height: 28.sp),

                Column(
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
                CustomButton(
                  height: 48.sp,
                  backgroundColor: AppColors.primary,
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
                ),
                SizedBox(height: 20.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
