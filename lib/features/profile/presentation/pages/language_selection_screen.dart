import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/localization/locale_cubit.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_warning_card.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_state.dart';
import 'package:sparko/generated/l10n.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedLanguage = 'ar';

  @override
  void initState() {
    super.initState();
    _selectedLanguage = context.read<LocaleCubit>().state.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final profileLanguage = state.profile?.languageCode;
        if (profileLanguage != null &&
            (profileLanguage == 'ar' || profileLanguage == 'en') &&
            profileLanguage != _selectedLanguage) {
          setState(() => _selectedLanguage = profileLanguage);
        }
        final message = state.message;
        if (state.status == ProfileStatus.error &&
            message != null &&
            message.isNotEmpty) {
          AppSnackBar.show(context, message, type: AppSnackBarType.error);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Reusable Custom App Bar (renders centered title and RTL-aligned back button)
                  CustomAppBar(
                    showBackButton: true,
                    rightArrow:
                        false, // Places the back button on the right side under RTL
                    showLogo: false,
                    title: S.of(context).selectLanguage,
                    centerTitle: true,
                    onBack: () => Navigator.of(context).pop(),
                  ),
                  SizedBox(height: 32.h),

                  // Arabic Option Card
                  GestureDetector(
                    onTap: state.isSaving ? null : () => _changeLanguage('ar'),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: _selectedLanguage == 'ar'
                            ? AppColors.primary.withOpacity(0.06)
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(24.r),
                        border: Border.all(
                          color: _selectedLanguage == 'ar'
                              ? AppColors.primary
                              : AppColors.gray3,
                          width: _selectedLanguage == 'ar' ? 1.5.w : 1.w,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Saudi Arabia Flag (rendered as Emoji)
                          Text("🇸🇦", style: TextStyle(fontSize: 28.sp)),
                          SizedBox(width: 12.w),
                          // Text Column
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  S.of(context).arabic,
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(
                                        color: _selectedLanguage == 'ar'
                                            ? AppColors.primary
                                            : AppColors.darkBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  S.of(context).arabicDefault,
                                  style: AppTextStyles.medium12(context)
                                      .copyWith(
                                        color: _selectedLanguage == 'ar'
                                            ? AppColors.primary.withOpacity(0.8)
                                            : AppColors.slateGrey.withOpacity(
                                                0.6,
                                              ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 16.w),
                          // Radio Check Circle
                          SvgIcon(
                            asset: _selectedLanguage == 'ar'
                                ? AppAssets.checkSelected
                                : AppAssets.checkEmpty,
                            width: 24.w,
                            height: 24.h,
                            color: _selectedLanguage == 'ar'
                                ? AppColors.primary
                                : AppColors.gray4,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // English Option Card
                  GestureDetector(
                    onTap: state.isSaving ? null : () => _changeLanguage('en'),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: _selectedLanguage == 'en'
                            ? AppColors.primary.withOpacity(0.06)
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(24.r),
                        border: Border.all(
                          color: _selectedLanguage == 'en'
                              ? AppColors.primary
                              : AppColors.gray3,
                          width: _selectedLanguage == 'en' ? 1.5.w : 1.w,
                        ),
                      ),
                      child: Row(
                        children: [
                          // UK Flag (rendered as Emoji)
                          Text("🇬🇧", style: TextStyle(fontSize: 28.sp)),
                          SizedBox(width: 12.w),
                          // Text Column
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  S.of(context).english,
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(
                                        color: _selectedLanguage == 'en'
                                            ? AppColors.primary
                                            : AppColors.darkBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  S.of(context).englishSoon,
                                  style: AppTextStyles.medium12(context)
                                      .copyWith(
                                        color: AppColors.slateGrey.withOpacity(
                                          0.6,
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 16.w),
                          // Radio Check Circle
                          SvgIcon(
                            asset: _selectedLanguage == 'en'
                                ? AppAssets.checkSelected
                                : AppAssets.checkEmpty,
                            width: 24.w,
                            height: 24.h,
                            color: _selectedLanguage == 'en'
                                ? AppColors.primary
                                : AppColors.gray4,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Warning Informative Yellow Alert Box
                  CustomWarningCard(title: S.of(context).languageWarning),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _changeLanguage(String languageCode) async {
    final profileCubit = context.read<ProfileCubit>();
    final localeCubit = context.read<LocaleCubit>();
    final success = await profileCubit.updateLanguage(languageCode);
    if (!mounted || !success) return;
    await localeCubit.changeLanguage(languageCode);
    if (!mounted) return;
    setState(() => _selectedLanguage = languageCode);
  }
}
