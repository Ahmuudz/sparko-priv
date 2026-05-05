import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class CountryOption {
  const CountryOption({
    required this.name,
    required this.flag,
    required this.code,
  });

  final String name;
  final String flag;
  final String code;
}

const List<CountryOption> kBasicDataCountries = [
  CountryOption(
    name: AppStrings.countrySaudiArabia,
    flag: AppStrings.flagSaudiArabia,
    code: AppStrings.codeSaudiArabia,
  ),
  CountryOption(
    name: AppStrings.countryEgypt,
    flag: AppStrings.flagEgypt,
    code: AppStrings.codeEgypt,
  ),
  CountryOption(
    name: AppStrings.countryUnitedArabEmirates,
    flag: AppStrings.flagUnitedArabEmirates,
    code: AppStrings.codeUnitedArabEmirates,
  ),
  CountryOption(
    name: AppStrings.countryKuwait,
    flag: AppStrings.flagKuwait,
    code: AppStrings.codeKuwait,
  ),
  CountryOption(
    name: AppStrings.countryQatar,
    flag: AppStrings.flagQatar,
    code: AppStrings.codeQatar,
  ),
  CountryOption(
    name: AppStrings.countryOman,
    flag: AppStrings.flagOman,
    code: AppStrings.codeOman,
  ),
  CountryOption(
    name: AppStrings.countryBahrain,
    flag: AppStrings.flagBahrain,
    code: AppStrings.codeBahrain,
  ),
  CountryOption(
    name: AppStrings.countryJordan,
    flag: AppStrings.flagJordan,
    code: AppStrings.codeJordan,
  ),
  CountryOption(
    name: AppStrings.countryLebanon,
    flag: AppStrings.flagLebanon,
    code: AppStrings.codeLebanon,
  ),
  CountryOption(
    name: AppStrings.countryMorocco,
    flag: AppStrings.flagMorocco,
    code: AppStrings.codeMorocco,
  ),
];




class BasicDataIntro extends StatelessWidget {
  const BasicDataIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.basicDataTitle,
          style: AppTextStyles.semiBold24(
            context,
          ).copyWith(color: AppColors.darkBlack, height: 1.7),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          AppStrings.basicDataSubtitle,
          style: AppTextStyles.medium12(
            context,
          ).copyWith(color: AppColors.darkBlack.withOpacity(0.5), height: 1.7),
        ),
      ],
    );
  }
}

class BasicDataProgressIndicator extends StatelessWidget {
  const BasicDataProgressIndicator({
    super.key,
    this.activeSegments = 1,
    this.totalSegments = 3,
  });

  final int activeSegments;
  final int totalSegments;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSegments, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : AppSizes.progressGap / 2,
              right: index == totalSegments - 1 ? 0 : AppSizes.progressGap / 2,
            ),
            child: Container(
              height: AppSizes.segmentHeight,
              decoration: BoxDecoration(
                color: index < activeSegments
                    ? AppColors.primary
                    : AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppSizes.segmentRadius),
              ),
            ),
          ),
        );
      }),
    );
  }
}




class BasicDataTermsRow extends StatelessWidget {
  const BasicDataTermsRow({
    super.key,
    required this.isChecked,
    required this.onChanged,
    required this.onTermsTap,
  });

  final bool isChecked;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTermsTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: AppSizes.checkboxSize,
          height: AppSizes.checkboxSize,
          child: Checkbox(
            value: isChecked,
            onChanged: onChanged,
            activeColor: AppColors.secondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppSizes.checkboxCornerRadius,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                AppStrings.agreementPrefix,
                style: AppTextStyles.medium14(
                  context,
                ).copyWith(color: AppColors.darkBlack),
              ),
              GestureDetector(
                onTap: onTermsTap,
                child: Text(
                  AppStrings.termsAndConditions,
                  style: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: AppColors.secondary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
