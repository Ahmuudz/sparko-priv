import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_text_form_field.dart';
import 'package:sparko/core/widgets/custom_dropdown_field.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/features/profile/presentation/widgets/training_focus_card.dart';
import 'package:sparko/generated/l10n.dart';

class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({super.key});

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  // Text editing controllers pre-filled with Majed's premium mockup data
  final TextEditingController _fullNameController = TextEditingController(text: "ماجد بقشان");
  final TextEditingController _nationalIdController = TextEditingController(text: "1098765432");
  final TextEditingController _spkIdController = TextEditingController(text: "SPK-U-2026-01");
  final TextEditingController _mobileController = TextEditingController(text: "0555555555");
  final TextEditingController _emailController = TextEditingController(text: "majed@sparko.sa");

  // Selection dropdown values
  String _selectedCity = "الرياض";
  String _selectedCountry = "المملكة العربية السعودية";
  String _selectedMajor = "هندسة برمجيات";

  // Training focus toggle selection state
  // true = التخصص الحالي (Current major), false = تخصص أخر (Other major)
  bool _focusCurrentMajor = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _nationalIdController.dispose();
    _spkIdController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _onUpdateData() {
    AppSnackBar.show(
      context,
      S.of(context).updatingAccountData,
      type: AppSnackBarType.success,
    );

    // Dynamic delay to show updating and pop back
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.pop(context);
        AppSnackBar.show(
          context,
          S.of(context).dataUpdatedSuccess,
          type: AppSnackBarType.success,
        );
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              // App Bar (RTL aligned, right back button)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomAppBar(
                  showBackButton: true,
                  rightArrow: false, // Placed on right under RTL
                  showLogo: false,
                  title: S.of(context).accountDetails,
                  centerTitle: true,
                  onBack: () => Navigator.of(context).pop(),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. Profile Avatar with floating edit pen icon
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              width: 100.w,
                              height: 100.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.white,
                                border: Border.all(color: AppColors.white, width: 4.w),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [AppColors.primary, AppColors.primary.withOpacity(0.6)],
                                      begin: Alignment.topRight,
                                      end: Alignment.bottomLeft,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "م", // Initials for Majed
                                      style: AppTextStyles.semiBold24(context).copyWith(
                                        color: AppColors.white,
                                        fontSize: 32.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Floating circular Edit Icon bottom-right
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  AppSnackBar.show(
                                    context,
                                    S.of(context).editProfilePicSoon,
                                    type: AppSnackBarType.success,
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: SvgIcon(
                                    asset: AppAssets.edit,
                                    color: AppColors.primary,
                                    width: 16.w,
                                    height: 16.h,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 32.h),

                      // 2. Personal Fields Block (National ID & Full Name in Row)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Full Name (Right)
                          Expanded(
                            child: CustomTextFormField(
                              label: S.of(context).fullName,
                              hint: S.of(context).fullName,
                              controller: _fullNameController,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          // National ID (Left)
                          Expanded(
                            child: CustomTextFormField(
                              label: S.of(context).nationalId,
                              hint: S.of(context).nationalId,
                              controller: _nationalIdController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16.h),

                      // 3. Read-Only SPK ID Field
                      CustomTextFormField(
                        label: S.of(context).spkId,
                        hint: S.of(context).spkId,
                        controller: _spkIdController,
                        readOnly: true,
                        textColor: AppColors.primary,
                      ),

                      SizedBox(height: 16.h),

                      // 4. Contact Fields (Mobile Number)
                      CustomTextFormField(
                        label: S.of(context).mobileNumber,
                        hint: S.of(context).mobileNumber,
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                      ),

                      SizedBox(height: 16.h),

                      // 5. Contact Fields (Email Address)
                      CustomTextFormField(
                        label: S.of(context).email,
                        hint: S.of(context).email,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      SizedBox(height: 16.h),

                      // 6. Location Details Row (City & Country dropdowns)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Country (Right in RTL)
                          Expanded(
                            child: CustomDropdownField(
                              label: S.of(context).country,
                              hint: S.of(context).selectCountry,
                              value: _selectedCountry,
                              items: const [
                                "المملكة العربية السعودية",
                                "الإمارات العربية المتحدة",
                                "الكويت",
                                "عمان",
                              ],
                              onSelected: (value) {
                                if (value != null) {
                                  setState(() => _selectedCountry = value);
                                }
                              },
                            ),
                          ),
                          SizedBox(width: 12.w),
                          // City (Left in RTL)
                          Expanded(
                            child: CustomDropdownField(
                              label: S.of(context).city,
                              hint: S.of(context).selectCity,
                              value: _selectedCity,
                              items: const [
                                "الرياض",
                                "جدة",
                                "الدمام",
                                "مكة المكرمة",
                                "المدينة المنورة",
                              ],
                              onSelected: (value) {
                                if (value != null) {
                                  setState(() => _selectedCity = value);
                                }
                              },
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16.h),

                      // 7. University Major Field (Dropdown)
                      CustomDropdownField(
                        label: S.of(context).universityMajor,
                        hint: S.of(context).selectUniversityMajor,
                        value: _selectedMajor,
                        items: const [
                          "هندسة برمجيات",
                          "علوم حاسب",
                          "نظم معلومات",
                          "تقنية معلومات",
                          "ذكاء اصطناعي",
                        ],
                        onSelected: (value) {
                          if (value != null) {
                            setState(() => _selectedMajor = value);
                          }
                        },
                      ),

                      SizedBox(height: 20.h),

                      // 8. Training Focus Options Selector
                      Text(
                        S.of(context).trainingFocus,
                        style: AppTextStyles.semiBold14(context).copyWith(
                          color: AppColors.slateBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          // Option 2: Current Major (Right in RTL)
                          TrainingFocusCard(
                            title: S.of(context).currentMajor,
                            description: S.of(context).currentMajorDesc,
                            isSelected: _focusCurrentMajor,
                            onTap: () => setState(() => _focusCurrentMajor = true),
                          ),
                          SizedBox(width: 12.w),
                          // Option 1: Other Major (Left in RTL)
                          TrainingFocusCard(
                            title: S.of(context).otherMajor,
                            description: S.of(context).otherMajorDesc,
                            isSelected: !_focusCurrentMajor,
                            onTap: () => setState(() => _focusCurrentMajor = false),
                          ),
                        ],
                      ),

                      SizedBox(height: 40.h),

                      // 9. Update Button
                      CustomButton(
                        onPressed: _onUpdateData,
                        text: S.of(context).updateData,
                        backgroundColor: AppColors.primary,
                        borderRadius: 12.r,
                        height: 48.h,
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
