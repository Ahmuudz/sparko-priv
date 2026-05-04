import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/theme/app_colors.dart';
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

  final List<Map<String, String>> _onboardingPages = [
    {
      'title': 'مرحباً بك في \u2066Sparko\u2069',
      'description':
          ' منظومة وطنية ﻹدارة وتوثيق التجربة المهنية والتدريبية وفق  معايير إحترافية عالمية، تهدف إﱃ ربط اﳌستفيدين والجهات ﰲ بيئة رقمية موثوقة وموحدة \u2066sparco\u2069',
    },
    {
      'title': 'معيار جديد لإدارة المسارات المهنية والتدريبية',
      'description':
          'معيار جديد لإدارة المسارات المهنية والتدريبيةمن خلال Sparko، يتم تنظيم اﳌهام، تتبع اﻷداء، توثيق الإنجازات، وإصدار التقارير، واحتساب الخبرة اﳌهنية بطريقة رقمية معتمدة على مستوى الجهات واﳌؤسسات.',
    },
    {
      'title': 'من التسجيل إﱃ التوثيق النهاﰄ',
      'description':
          'ابدأ بإنشاء حسابك، استلم مهامك اليومية، وﺛّق إنجازاتك، وتابع تقييمك، واحصل على تقريرك النهاﰄ ضمن نظام مصمم لدعم الجدية والاحترافية ﰲ التطوير المهني.',
    },
  ];

  void _goToNextPage() {
    if (_currentPage < _onboardingPages.length) {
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
    final isLastPage = _currentPage == _onboardingPages.length;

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

    final currentPageData = _onboardingPages[_currentPage];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
         
          Padding(
            padding:  EdgeInsets.only(top: 60.sp),
            child: Image.asset('assets/images/onboardingimage.png', fit: BoxFit.cover),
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
                            // TODO(dev): Navigate to next screen or main app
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
                      _onboardingPages.length + 1,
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
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            height: 1.5,
                            color: AppColors.darkBlack,
                          ),
                        ),
                        SizedBox(height: 8.sp),
                        Text(
                          currentPageData['description']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                            height: 1.69,
                            color: AppColors.darkBlack.withOpacity(0.5),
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
