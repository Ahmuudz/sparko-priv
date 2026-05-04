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

class BasicDataHeader extends StatelessWidget {
  const BasicDataHeader({super.key, required this.onBackPressed});

  final VoidCallback onBackPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.headerHeight,
      child: Row(
        children: [
          InkWell(
            onTap: onBackPressed,
            borderRadius: BorderRadius.circular(AppSizes.inputBorderRadius),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppSizes.headerActionBox,
                  height: AppSizes.headerActionBox,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.gray3),
                    borderRadius: BorderRadius.circular(
                      AppSizes.inputBorderRadius,
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.neutralBlack,
                    size: AppSizes.headerIconSize,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  AppStrings.back,
                  style: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                ),
              ],
            ),
          ),
          const Spacer(),
          SvgIcon(
            asset: AppStrings.logoAsset,
            width: AppSizes.logoWidth,
            height: AppSizes.logoHeight,
          ),
          const Spacer(),
          const SizedBox(width: AppSizes.logoSpacer),
        ],
      ),
    );
  }
}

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

class BasicDataFormField extends StatelessWidget {
  const BasicDataFormField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
    this.borderRadius = AppSizes.inputBorderRadius,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final double borderRadius;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: AppTextStyles.medium14(
              context,
            ).copyWith(color: AppColors.darkBlack),
          ),
        if (label.isNotEmpty) const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          textAlign: TextAlign.right,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          onFieldSubmitted: onFieldSubmitted,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.regular16(
              context,
            ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: AppSpacing.fieldContentPadding,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.gray3),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CountryPickerField extends StatelessWidget {
  const CountryPickerField({
    super.key,
    required this.country,
    required this.onChanged,
  });

  final CountryOption country;
  final ValueChanged<CountryOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showCountryPicker(context),
      borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
      child: Container(
        height: AppSizes.fieldHeight,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.gray3),
          borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              country.flag,
              style: AppTextStyles.regular18(
                context,
              ).copyWith(fontSize: AppSizes.countryFlagSize),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              country.code,
              style: AppTextStyles.medium16(
                context,
              ).copyWith(color: AppColors.darkBlack),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.gray4,
              size: AppSizes.countryCodeIconSize,
            ),
          ],
        ),
      ),
    );
  }

  void _showCountryPicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.sheetTopRadius),
        ),
      ),
      builder: (sheetContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.5,
            maxChildSize: 1.0,
            expand: false,
            builder: (_, scrollController) {
              return Column(
                children: [
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    width: AppSizes.sheetHandleWidth,
                    height: AppSizes.sheetHandleHeight,
                    decoration: BoxDecoration(
                      color: AppColors.gray3,
                      borderRadius: BorderRadius.circular(
                        AppSizes.sheetHandleHeight / 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Padding(
                    padding: AppSpacing.bottomSheetHorizontal,
                    child: Row(
                      children: [
                        Text(
                          AppStrings.selectCountryTitle,
                          style: AppTextStyles.semiBold18(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          icon: const Icon(Icons.close, color: AppColors.gray4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Padding(
                    padding: AppSpacing.bottomSheetHorizontal,
                    child: Container(
                      height: AppSizes.searchFieldHeight,
                      padding: AppSpacing.bottomSheetFieldPadding,
                      decoration: BoxDecoration(
                        color: AppColors.gray1,
                        borderRadius: BorderRadius.circular(
                          AppSizes.inputBorderRadius,
                        ),
                        border: Border.all(color: AppColors.gray3),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: AppColors.gray4,
                            size: AppSizes.countryCodeIconSize,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: TextField(
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: AppStrings.countrySearchHint,
                                hintStyle: AppTextStyles.regular14(
                                  context,
                                ).copyWith(color: AppColors.gray4),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Expanded(
                    child: ListView.separated(
                      controller: scrollController,
                      padding: AppSpacing.bottomSheetHorizontal,
                      itemCount: kBasicDataCountries.length,
                      separatorBuilder: (_, __) =>
                          const Divider(height: 1, color: AppColors.gray2),
                      itemBuilder: (context, index) {
                        final option = kBasicDataCountries[index];
                        return InkWell(
                          onTap: () {
                            onChanged(option);
                            Navigator.pop(sheetContext);
                          },
                          child: Padding(
                            padding: AppSpacing.bottomSheetItemPadding,
                            child: Row(
                              children: [
                                Text(
                                  option.flag,
                                  style: AppTextStyles.regular18(context)
                                      .copyWith(
                                        fontSize: AppSizes.countryFlagSize,
                                      ),
                                ),
                                const SizedBox(width: AppSpacing.lg),
                                Expanded(
                                  child: Text(
                                    option.name,
                                    style: AppTextStyles.medium16(
                                      context,
                                    ).copyWith(color: AppColors.neutralBlack),
                                  ),
                                ),
                                Text(
                                  option.code,
                                  style: AppTextStyles.regular16(
                                    context,
                                  ).copyWith(color: AppColors.gray4),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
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
