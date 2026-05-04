import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/constants/onboarding_data.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/onboarding/presentation/widgets/onboarding_last_page.dart';

/// Onboarding screen showcasing app features and journey.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;

  void _goToNextPage() {
    if (_currentPage < onboardingPages.length) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == onboardingPages.length;

    if (isLastPage) {
      return OnboardingLastPage(
        onBack: _goToPreviousPage,
        onSkip: () {
          // TODO(dev): Navigate to main app
        },
        onStartNow: () {
          // TODO(dev): Navigate to signup
        },
        onLogin: () {
          // TODO(dev): Navigate to login
        },
      );
    }

    final currentPageData = onboardingPages[_currentPage];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 60.sp),
            child: Image.asset(
              'assets/images/onboardingimage.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.sp),
              child: Column(
                children: [
                  // Header with skip option
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.sp),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: _goToPreviousPage,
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
                        Center(
                          child: SvgPicture.asset(
                            'assets/images/Group.svg',
                            height: 43.3.sp,
                            width: 100.sp,
                            color: AppColors.primary,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, 'login');
                          },
                          child: Text(
                            'تخطي',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: const Color.fromARGB(255, 0, 0, 0),
                                  fontSize: 12,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.sp),
                  const Spacer(),
                  // Progress Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingPages.length + 1,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: index == _currentPage ? 28.sp : 8.sp,
                        height: 8.sp,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: index == _currentPage
                              ? AppColors.primary
                              : AppColors.primary.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 32.sp),
                  // Title and Description
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          currentPageData['title']!,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          softWrap: true,
                          style: AppTextStyles.semiBold20(
                            context,
                          ).copyWith(color: AppColors.darkBlack, height: 1.7),
                        ),
                        SizedBox(height: 8.sp),
                        Text(
                          currentPageData['description']!,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          softWrap: true,
                          style: AppTextStyles.regular13(context).copyWith(
                            color: AppColors.darkBlack.withOpacity(0.5),
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.sp),
                  // Next Button
                  CustomButton(
                    height: 48.sp,
                    onPressed: _goToNextPage,
                    text: 'التالي',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
