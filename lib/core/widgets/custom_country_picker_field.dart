import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/auth/presentation/widgets/register_screen_widgets.dart';

class CustomCountryPickerField extends StatelessWidget {
  const CustomCountryPickerField({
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
