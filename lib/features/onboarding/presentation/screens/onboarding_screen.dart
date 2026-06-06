import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/constants/onboarding_data.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/widgets/arrow_back_button.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/onboarding/presentation/screens/entry_screen.dart';
import 'package:sparko/generated/l10n.dart';

/// Onboarding screen showcasing app features and journey.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;

  void _goToFirstPage() {
    if (_currentPage != 0) {
      setState(() {
        _currentPage = 0;
      });
    }
  }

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
      return EntryPage(onBack: _goToPreviousPage);
    }

    final currentPageData = onboardingPages[_currentPage];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 60.sp),
            child: Image.asset(AppAssets.onboarding, fit: BoxFit.cover),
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
                          onTap: () {
                            _goToFirstPage();
                            Navigator.pushNamed(context, AppRoutes.entry);
                          },
                          child: Text(
                            S.of(context).skip,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColors.gray4,
                                  fontSize: 12,
                                ),
                          ),
                        ),

                        Center(
                          child: SvgPicture.asset(
                            AppAssets.logo,
                            height: 43.3.sp,
                            width: 100.sp,
                            color: AppColors.primary,
                          ),
                        ),

                        if (currentPageData != onboardingPages.first) ...[
                          ArrowBackButton(
                            iconOnRight: true,
                            onTap: _goToPreviousPage,
                          ),
                        ] else ...[
                          SizedBox(width: 52.sp), // Placeholder for spacing
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 32.sp),
                  const Spacer(),
                  // Progress Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    textDirection: TextDirection.rtl,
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
                    text: S.of(context).next,
                    textStyle: AppTextStyles.semiBold16(context).copyWith(
                      color: AppColors.white,
                    ),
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
