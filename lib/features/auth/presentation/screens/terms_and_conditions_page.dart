import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/terms_and_conditions_texts.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/auth/presentation/widgets/terms_screen_widgets.dart';
import 'package:sparko/generated/l10n.dart';

class TermsAndConditionsPage extends StatefulWidget {
  const TermsAndConditionsPage({super.key});

  @override
  State<TermsAndConditionsPage> createState() => _TermsAndConditionsPageState();
}

class _TermsAndConditionsPageState extends State<TermsAndConditionsPage> {
  bool _isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.sp, vertical: 8.sp),
          child: Column(
            children: [
              CustomAppBar(
                showBackButton: true,
                rightArrow: true,
                showLogo: false,
              ),
              SizedBox(height: 24.sp),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.sp,
                      vertical: 8.sp,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                TermsAndConditionsTexts.getHeaderTitle(context),
                                style: AppTextStyles.semiBold20(context)
                                    .copyWith(
                                      color: AppColors.darkBlack,
                                      height: 1.5,
                                    ),
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(width: 8.sp),
                              SvgIcon(
                                asset: AppAssets.logo,
                                width: 85.9.sp,
                                height: 40.sp,
                              ),
                            ],
                          ),
                          SizedBox(height: 24.sp),
                          Container(
                            padding: EdgeInsets.all(8.sp),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              border: Border.all(color: AppColors.gray2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: TermsAndConditionsTexts.getPolicyItems(context)
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                    return TermsAndConditionsPolicyItem(
                                      number: '${entry.key + 1}',
                                      title: entry.value['title']!,
                                      description:
                                          entry.value['description']!,
                                    );
                                  })
                                  .toList(),
                            ),
                          ),
                          SizedBox(height: 24.sp),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.sp,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 24.sp,
                                  height: 24.sp,
                                  child: Checkbox(
                                    value: _isAgreed,
                                    onChanged: (value) {
                                      setState(() {
                                        _isAgreed = value ?? false;
                                      });
                                    },
                                    activeColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        6,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.sp),
                                Expanded(
                                  child: Text(
                                    S.of(context).termsAgreedCheckboxLabel,
                                    style: AppTextStyles.medium12(
                                      context,
                                    ).copyWith(color: AppColors.darkBlack),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16.sp),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.sp),
                child: CustomButton(
                  height: 48.sp,
                  borderRadius: 12,
                  backgroundColor: _isAgreed
                      ? AppColors.primary
                      : AppColors.gray2,
                  textColor: _isAgreed ? AppColors.white : AppColors.gray4,
                  onPressed: () {
                    if (_isAgreed) {
                      Navigator.of(context).pushNamed(AppRoutes.register);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            S.of(context).termsToastMessage,
                            style: AppTextStyles.medium14(
                              context,
                            ).copyWith(color: AppColors.white),
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  text: S.of(context).next,
                  textStyle: AppTextStyles.semiBold16(context).copyWith(
                    color: _isAgreed ? AppColors.white : AppColors.gray4,
                  ),
                ),
              ),
              SizedBox(height: 16.sp),
            ],
          ),
        ),
      ),
    );
  }
}
