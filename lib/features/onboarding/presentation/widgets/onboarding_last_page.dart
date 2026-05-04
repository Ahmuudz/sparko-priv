import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';

class OnboardingLastPage extends StatelessWidget {
  const OnboardingLastPage({
    super.key,
    required this.onBack,
    required this.onSkip,
    required this.onStartNow,
    required this.onLogin,
  });

  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onStartNow;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 16.sp),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onBack,
                    child: Row(
                      children: [
                        Container(
                          width: 52.sp,
                          height: 52.sp,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.gray3),
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            size: 22.sp,
                            color: AppColors.neutralBlack,
                          ),
                        ),
                        SizedBox(width: 10.sp),
                        Text(
                          'رجوع',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 12,
                              ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: onSkip,
                    child: Text(
                      'تخطي',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),

              SvgPicture.asset(
                'assets/images/Group.svg',
                width: 200.sp,
                height: 94.61.sp,
                color: AppColors.primary,
              ),
              SizedBox(height: 36.sp),
              Text(
                'جاهز للإنضمام إﱃ منظومة\u2066Sparko\u2069؟',
                textAlign: TextAlign.center,
                style: AppTextStyles.semiBold20(
                  context,
                ).copyWith(color: AppColors.darkBlack, height: 1.7),
              ),
              SizedBox(height: 14.sp),
              Text(
                'أنت اﻵن على بُعد خطوة من الدخول إﱃ منظومة مصممة وفق معايير إحترافية عالمية \nلدعم مسارك المهني والتدريبي ضمن بيئة موثوقة ومنظمة.',
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppTextStyles.regular12(context).copyWith(
                  color: AppColors.darkBlack.withOpacity(0.5),
                  fontSize: 12.sp
                 
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  final isActive = index == 3;
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.sp),
                    width: isActive ? 28.sp : 8.sp,
                    height: 8.sp,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: isActive
                          ? AppColors.primary
                          : AppColors.primary.withOpacity(0.35),
                    ),
                  );
                }),
              ),
              SizedBox(height: 36.sp),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      height: 58.sp,
                      borderRadius: 18,
                      onPressed: onStartNow,
                      text: 'إبدأ الآن',
                      textStyle: AppTextStyles.medium14(
                        context,
                      ).copyWith(color: AppColors.white),
                    ),
                  ),
                  SizedBox(width: 14.sp),
                  Expanded(
                    child: CustomButton(
                      height: 58.sp,
                      borderRadius: 18,
                      backgroundColor: AppColors.gray2,
                      textColor: AppColors.gray4,
                      onPressed: onLogin,
                      text: 'تسجيل الدخول',
                      textStyle: AppTextStyles.medium14(
                        context,
                      ).copyWith(color: AppColors.gray4),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.sp),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'بالمتابعة، أنت توافق على ',
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                    ),
                    TextSpan(
                      onEnter: (event) {
                        // Handle hover if needed
                      },
                      text: 'شروط الاستخدام',
                      style: AppTextStyles.medium12(
                        context,
                      ).copyWith(color: AppColors.secondary),
                    ),
                    TextSpan(
                      text: ' و ',
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                    ),
                    TextSpan(
                      onEnter: (event) {
                        // Handle hover if needed
                      },
                      text: 'سياسة الخصوصية',
                      style: AppTextStyles.medium12(
                        context,
                      ).copyWith(color: AppColors.secondary),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
