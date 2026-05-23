import 'package:flutter/material.dart';
import 'package:sparko/core/auth/registration_flow_cache.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/constants/registration_step_two_data.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_dropdown_field.dart';
import 'package:sparko/core/widgets/custom_progress_bar.dart';
import 'package:sparko/core/widgets/custom_radio_option.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';

class RegistrationStepTwoScreen extends StatefulWidget {
  const RegistrationStepTwoScreen({super.key});

  @override
  State<RegistrationStepTwoScreen> createState() =>
      _RegistrationStepTwoScreenState();
}

class _RegistrationStepTwoScreenState extends State<RegistrationStepTwoScreen> {
  late RegistrationStepTwoData _data;
  String? _classificationError;

  @override
  void initState() {
    super.initState();
    _data = RegistrationStepTwoData();
    final cache = sl<RegistrationFlowCache>();
    if (cache.country != null) {
      _data.selectedCountry = cache.country!;
    }
    if (cache.city != null) {
      _data.selectedCity = cache.city!;
    }
    if (cache.classificationLabel != null) {
      _data.selectedClassification = cache.classificationLabel;
    }
    if (cache.affiliationEntity != null) {
      _data.selectedEntity = cache.affiliationEntity;
    }
  }

  void _onNext() {
    if (_data.selectedClassification == null) {
      setState(() {
        _classificationError =
            AppStrings.validationRegistrationClassificationRequired;
      });
      return;
    }
    setState(() => _classificationError = null);

    if (_data.selectedCountry == null || _data.selectedCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'يرجى اختيار الدولة والمدينة',
            style: AppTextStyles.medium14(
              context,
            ).copyWith(color: AppColors.white),
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    sl<RegistrationFlowCache>().saveStepTwo(
      country: _data.selectedCountry!,
      city: _data.selectedCity!,
      classificationLabel: _data.selectedClassification!,
      affiliationEntity: _data.selectedEntity ?? 'أخرى',
    );
    Navigator.pushNamed(context, AppRoutes.registrationstepthree);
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
                CustomAppBar(showBackButton: true, showLogo: false),

                const SizedBox(height: AppSpacing.xxl),

                SectionHeaderWidget(
                  title: 'مرحبا بك في منظومة ',
                  subtitle: 'أنشئ حسابك للبدء في رحلتك المهنية',
                  
                ),

                CustomProgressBar(
                  completedSteps: 2,
                  totalSteps: 3,
                  activeColor: AppColors.primary,
                ),
                const SizedBox(height: AppSpacing.xxxl),
                _buildLocationFields(),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'تصنيفك',
                  style: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: AppColors.darkBlack),
                ),
                const SizedBox(height: AppSpacing.md),
                ..._data.classifications.map((classification) {
                  final isSelected =
                      _data.selectedClassification != null &&
                      _data.selectedClassification == classification;

                  return CustomRadioOption(
                    title: classification,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _classificationError = null;
                        if (_data.selectedClassification == classification) {
                          _data.selectedClassification = null;
                        } else {
                          _data.selectedClassification = classification;
                        }
                      });
                    },
                  );
                }),
                if (_classificationError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _classificationError!,
                    style: AppTextStyles.regular12(
                      context,
                    ).copyWith(color: Theme.of(context).colorScheme.error),
                  ),
                ],

                const SizedBox(height: AppSpacing.xxl),
                CustomDropdownField(
                  label: 'الجهة التي تنتسب إليها',
                  hint: "الجهة التي تنتسب إليها",
                  value: _data.selectedEntity,
                  items:
                      _data.countryEntities[_data.selectedCountry] ?? ['أخرى'],
                  onSelected: (value) {
                    if (value != null) {
                      setState(() => _data.selectedEntity = value);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.huge),
                CustomButton(text: 'التالي', height: 56, onPressed: _onNext),
                const SizedBox(height: AppSpacing.huge),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationFields() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: CustomDropdownField(
            label: 'الدولة',
            hint: "الدولة",
            value: _data.selectedCountry,
            items: _data.countryCities.keys.toList(),
            onSelected: (value) {
              if (value != null) {
                setState(() {
                  _data.selectedCountry = value;
                  _data.selectedCity = null;
                  _data.selectedEntity = null;
                });
              }
            },
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: CustomDropdownField(
            label: 'المدينة',
            hint: "المدينة",
            value: _data.selectedCity,
            items: _data.countryCities[_data.selectedCountry] ?? [],
            onSelected: (value) {
              if (value != null) setState(() => _data.selectedCity = value);
            },
          ),
        ),
      ],
    );
  }
}
