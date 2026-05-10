import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/terms_and_conditions_texts.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/widgets/terms_screen_widgets.dart';

class TermsAndConditionsPage extends StatefulWidget {
  const TermsAndConditionsPage({super.key});

  @override
  State<TermsAndConditionsPage> createState() => _TermsAndConditionsPageState();
}

class _TermsAndConditionsPageState extends State<TermsAndConditionsPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.sp, vertical: 16.sp),
          child: Column(
            children: [
           CustomAppBar(showBackButton: true, rightArrow: true),
              SizedBox(height: 24.sp),
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: RawScrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                    thickness: 6,
                    trackColor: AppColors.gray2,
                    radius: const Radius.circular(500),
                    thumbColor: AppColors.darkBlack,
                    trackVisibility: true,
                    trackRadius: const Radius.circular(500),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.sp,
                          vertical: 8.sp,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.sp),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                TermsAndConditionsTexts.headerTitle,
                                style: AppTextStyles.semiBold20(context)
                                    .copyWith(
                                      color: AppColors.darkBlack,
                                      height: 1.5,
                                    ),
                                textAlign: TextAlign.right,
                              ),
                              SizedBox(height: 12.sp),
                              Container(
                                padding: EdgeInsets.all(12.sp),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  border: Border.all(color: AppColors.gray3),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      TermsAndConditionsTexts.summaryTitle,
                                      style: AppTextStyles.regular14(
                                        context,
                                      ).copyWith(color: AppColors.darkBlack),
                                      textAlign: TextAlign.right,
                                    ),
                                    SizedBox(height: 12.sp),
                                    ...TermsAndConditionsTexts.policyItems
                                        .asMap()
                                        .entries
                                        .map((entry) {
                                          return TermsAndConditionsPolicyItem(
                                            number: '${entry.key + 1}',
                                            text: entry.value,
                                          );
                                        }),
                                    SizedBox(height: 12.sp),
                                    Text(
                                      TermsAndConditionsTexts.summaryNote,
                                      style: AppTextStyles.regular14(context)
                                          .copyWith(
                                            color: AppColors.darkBlack,
                                            height: 1.6,
                                          ),
                                      textAlign: TextAlign.right,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 32.sp),
                              Text(
                                TermsAndConditionsTexts.termsTitle,
                                style: AppTextStyles.semiBold20(context)
                                    .copyWith(
                                      color: AppColors.darkBlack,
                                      height: 1.5,
                                    ),
                                textAlign: TextAlign.right,
                              ),
                              SizedBox(height: 12.sp),
                              Text(
                                TermsAndConditionsTexts.termsBody,
                                style: AppTextStyles.regular12(context)
                                    .copyWith(
                                      color: AppColors.darkBlack,
                                      height: 1.7,
                                    ),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.sp),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      height: 48.sp,
                      borderRadius: 12,
                      backgroundColor: AppColors.gray2,
                      textColor: AppColors.gray4,
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pop();
                      },
                      text: 'عدم الموافقة والعودة',
                      textStyle: AppTextStyles.medium14(
                        context,
                      ).copyWith(color: AppColors.gray4),
                    ),
                  ),
                  SizedBox(width: 16.sp),
                  Expanded(
                    child: CustomButton(
                      height: 48.sp,
                      borderRadius: 12,
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.register);
                      },
                      text: 'الموافقة على الشروط',
                      textStyle: AppTextStyles.medium14(
                        context,
                      ).copyWith(color: AppColors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.sp),
            ],
          ),
        ),
      ),
    );
  }
}
