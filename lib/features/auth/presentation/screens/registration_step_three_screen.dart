import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/constants/registration_step_three_data.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_dropdown_field.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/custom_progress_bar.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';
import 'package:sparko/core/widgets/custom_selection_card.dart';

class RegistrationStepThreeScreen extends StatefulWidget {
  const RegistrationStepThreeScreen({super.key});

  @override
  State<RegistrationStepThreeScreen> createState() =>
      _RegistrationStepThreeScreenState();
}

class _RegistrationStepThreeScreenState
    extends State<RegistrationStepThreeScreen> {
  final RegistrationStepThreeData _data = RegistrationStepThreeData();
  String? _majorError;
  String? _trainingFocusError;

  void _validateAndSubmit() {
    final String? majorErr =
        (_data.selectedMajor == null || _data.selectedMajor!.trim().isEmpty)
        ? AppStrings.validationRegistrationMajorRequired
        : null;
    final String? focusErr = _data.selectedTrainingFocus == null
        ? AppStrings.validationRegistrationTrainingFocusRequired
        : null;

    setState(() {
      _majorError = majorErr;
      _trainingFocusError = focusErr;
    });

    if (majorErr != null || focusErr != null) {
      return;
    }

    Navigator.pushNamed(context, AppRoutes.otp);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: AppSpacing.pageHorizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomAppBar(showBackButton: true),
                const SizedBox(height: AppSizes.titleTopGap),
                const SectionHeaderWidget(
                  title: 'مرحباً بك في سباركو',
                  subtitle: 'أنشئ حسابك للبدء في رحلتك المهنية',
                ),
                const CustomProgressBar(
                  completedSteps: 3,
                  totalSteps: 3,
                  activeColor: AppColors.primary,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                CustomDropdownField(
                  label: 'التخصص الدراسي',
                  value: _data.selectedMajor ?? '',
                  items: _data.majors,
                  errorText: _majorError,
                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        _data.selectedMajor = value;
                        _majorError = null;
                      });
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'تُركز التدريب على',
                  style: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: AppColors.darkBlack),
                ),
                const SizedBox(height: AppSpacing.md),
                _buildTrainingFocusOptions(),
                if (_trainingFocusError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _trainingFocusError!,
                    style: AppTextStyles.regular12(context).copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                SizedBox(height: 16.sp),
                const CustomNoteContainer(
                  text:
                      'اختياراتك ستُستخدم لتخصيص عرض الفرص التدريبية المناسبة لك عبر سباركو كونكت',
                ),
                SizedBox(height: 48.sp),
                CustomButton(
                  text: 'إنشاء الحساب',
                  height: AppSizes.primaryButtonHeight,
                  borderRadius: AppSizes.primaryButtonRadius,
                  onPressed: _validateAndSubmit,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrainingFocusOptions() {
    final options = _data.trainingFocusOptions;
    return Row(
      children: [
        for (int index = 0; index < options.length; index++) ...[
          if (index > 0) const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: CustomSelectionCard(
              title: options[index].title,
              subtitle: options[index].subtitle,
              isSelected: _data.selectedTrainingFocus == index,
              onTap: () {
                setState(() {
                  _data.selectedTrainingFocus = index;
                  _trainingFocusError = null;
                });
              },
            ),
          ),
        ],
      ],
    );
  }
}
