import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/presentation/models/training_program_selection.dart';

import '../widgets/training_program_option_card.dart';
import '../widgets/training_program_options_list.dart';
import '../widgets/training_program_continue_button.dart';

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
      programType: TrainingProgramType.cooperative,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionInternshipTitle,
      description: AppStrings.trainingOptionInternshipDescription,
      icon: AppAssets.stethoscope,
      chips: AppStrings.trainingOptionInternshipChips,
      programType: TrainingProgramType.internship,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionQualificationTitle,
      description: AppStrings.trainingOptionQualificationDescription,
      icon: AppAssets.bookAlt,
      chips: AppStrings.trainingOptionQualificationChips,
      programType: TrainingProgramType.qualification,
    ),
    TrainingProgramOption(
      title: AppStrings.trainingOptionVocationalTitle,
      description: AppStrings.trainingOptionVocationalDescription,
      icon: AppAssets.briefcase,
      chips: AppStrings.trainingOptionVocationalChips,
      programType: TrainingProgramType.professional,
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
              child: const CustomAppBar(
                showBackButton: true,
                showLogo: false,
                title: 'اختر مسار التدريب الميداني',
                centerTitle: true,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
                child: Center(
                  child: SizedBox(
                    width: 398.sp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 16.sp),
                        TrainingProgramOptionsList(
                          options: _options,
                          selectedIndex: _selectedIndex,
                          onOptionSelected: (index) {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        ),
                        SizedBox(height: 28.sp),
                        TrainingProgramContinueButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed(
                              AppRoutes.cooperativeTrainingRoute,
                              arguments: TrainingProgramSelection(
                                title: _options[_selectedIndex].title,
                                programType:
                                    _options[_selectedIndex].programType,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20.sp),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
