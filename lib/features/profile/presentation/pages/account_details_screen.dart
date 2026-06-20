import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/profile/presentation/widgets/training_focus_card.dart';
import 'package:sparko/generated/l10n.dart';


class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({super.key});

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  static const Color _fieldBorder = Color(0xFFE2E8F0);

  final TextEditingController _spkIdController = TextEditingController(
    text: 'SPK-U-2026-01',
  );
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _nationalIdController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _affiliationController = TextEditingController();

  String _selectedCity = 'الرياض';
  String _selectedCountry = 'المملكة العربية السعودية';
  String _selectedMajor = 'هندسة برمجيات';
  String _selectedClassification = 'طالب جامعي';
  bool _isOtherMajorSelected = true;

  @override
  void dispose() {
    _spkIdController.dispose();
    _fullNameController.dispose();
    _nationalIdController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _affiliationController.dispose();
    super.dispose();
  }

  void _onUpdateData() {
    AppSnackBar.show(
      context,
      S.of(context).updatingAccountData,
      type: AppSnackBarType.success,
    );

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      Navigator.pop(context);
      AppSnackBar.show(
        context,
        S.of(context).dataUpdatedSuccess,
        type: AppSnackBarType.success,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomAppBar(
                    showBackButton: true,
                    showLogo: false,
                    title: S.of(context).accountDetails,
                    centerTitle: true,
                  ),
                  SizedBox(height: 30.h),
                  _buildAvatarSection(),
                  SizedBox(height: 36.h),
                  _buildAccountFields(),
                  SizedBox(height: 28.h),
                  _buildTrainingFocusSection(),
                  SizedBox(height: 32.h),
                  CustomButton(
                    onPressed: _onUpdateData,
                    text: S.of(context).updateData,
                    backgroundColor: AppColors.primary,
                    textColor: AppColors.white,
                    borderRadius: 16.r,
                    height: 56.h,
                    textStyle: AppTextStyles.semiBold16(context).copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                AppAssets.majedPic,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: GestureDetector(
              onTap: () {
                AppSnackBar.show(
                  context,
                  S.of(context).editProfilePicSoon,
                  type: AppSnackBarType.success,
                );
              },
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: SvgIcon(
                  asset: AppAssets.edit,
                  color: AppColors.primary,
                  width: 16.w,
                  height: 16.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountFields() {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: isRtl ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isRtl) ...[
              Expanded(
                child: _buildLabeledTextField(
                  label: S.of(context).fullName,
                  hint: S.of(context).fullName,
                  controller: _fullNameController,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildLabeledTextField(
                  label: S.of(context).spkId,
                  hint: S.of(context).spkId,
                  controller: _spkIdController,
                  readOnly: true,
                  valueColor: AppColors.primary,
                ),
              ),
            ] else ...[
              Expanded(
                child: _buildLabeledTextField(
                  label: S.of(context).spkId,
                  hint: S.of(context).spkId,
                  controller: _spkIdController,
                  readOnly: true,
                  valueColor: AppColors.primary,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildLabeledTextField(
                  label: S.of(context).fullName,
                  hint: S.of(context).fullName,
                  controller: _fullNameController,
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: 16.h),
        _buildLabeledTextField(
          label: S.of(context).nationalId,
          hint: S.of(context).nationalId,
          controller: _nationalIdController,
        ),
        SizedBox(height: 16.h),
        _buildLabeledTextField(
          label: S.of(context).mobileNumber,
          hint: S.of(context).mobileNumber,
          controller: _mobileController,
        ),
        SizedBox(height: 16.h),
        _buildLabeledTextField(
          label: S.of(context).email,
          hint: S.of(context).email,
          controller: _emailController,
        ),
        SizedBox(height: 16.h),
        Row(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          crossAxisAlignment: CrossAxisAlignment.start,
          
          children: [
            Expanded(
              child: _buildSelectField(
                label: S.of(context).country,
                value: _selectedCountry,
                hint: S.of(context).selectCountry,
                items: const [
                  'المملكة العربية السعودية',
                  'الإمارات العربية المتحدة',
                  'الكويت',
                  'عمان',
                ],
                onSelected: (value) {
                  if (value != null) {
                    setState(() => _selectedCountry = value);
                  }
                },
                valueColor: AppColors.darkBlack,
                arrowOpacity: 0.30,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildSelectField(
                label: S.of(context).city,
                value: _selectedCity,
                hint: S.of(context).selectCity,
                items: const ['الرياض', 'جدة', 'الدمام', 'مكة المكرمة'],
                onSelected: (value) {
                  if (value != null) {
                    setState(() => _selectedCity = value);
                  }
                },
                valueColor: AppColors.darkBlack,
                arrowOpacity: 0.30,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        _buildSelectField(
          label: S.of(context).classification,
          value: _selectedClassification,
          hint: _selectedClassification,
          items: const ['طالب جامعي', 'خريج', 'موظف', 'باحث عن عمل'],
          onSelected: (value) {
            if (value != null) {
              setState(() => _selectedClassification = value);
            }
          },
          valueColor: AppColors.darkBlack.withValues(alpha: 0.40),
          arrowOpacity: 0.30,
        ),
        SizedBox(height: 16.h),
        _buildSelectField(
          label: S.of(context).affiliation,
          value: _affiliationController.text.trim().isEmpty
              ? null
              : _affiliationController.text.trim(),
          hint: S.of(context).affiliation,
          items: const [
            'جامعة الملك سعود',
            'جامعة الملك عبدالعزيز',
            'أخرى',
          ],
          onSelected: (value) {
            setState(() {
              _affiliationController.text = value ?? '';
            });
          },
          valueColor: AppColors.darkBlack.withValues(alpha: 0.40),
          arrowOpacity: 0.00,
        ),
        SizedBox(height: 16.h),
        _buildSelectField(
          label: S.of(context).universityMajor,
          value: _selectedMajor,
          hint: S.of(context).selectUniversityMajor,
          items: const [
            'هندسة برمجيات',
            'علوم حاسب',
            'نظم معلومات',
            'تقنية معلومات',
            'ذكاء اصطناعي',
          ],
          onSelected: (value) {
            if (value != null) {
              setState(() => _selectedMajor = value);
            }
          },
          valueColor: AppColors.darkBlack.withValues(alpha: 0.40),
          arrowOpacity: 0.30,
        ),
      ],
    );
  }

  Widget _buildTrainingFocusSection() {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).trainingFocus,
          textAlign: isRtl ? TextAlign.right : TextAlign.left,
          style: AppTextStyles.semiBold14(context).copyWith(
            color: AppColors.darkBlack,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          children: [
            TrainingFocusCard(
              title: S.of(context).currentMajor,
              description: S.of(context).currentMajorDesc,
              isSelected: !_isOtherMajorSelected,
              onTap: () => setState(() => _isOtherMajorSelected = false),
            ),
            SizedBox(width: 12.w),
            TrainingFocusCard(
              title: S.of(context).otherMajor,
              description: S.of(context).otherMajorDesc,
              isSelected: _isOtherMajorSelected,
              onTap: () => setState(() => _isOtherMajorSelected = true),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLabeledTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool readOnly = false,
    Color? valueColor,
  }) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
     crossAxisAlignment: isRtl ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Text(
          label,
          textAlign: isRtl ? TextAlign.left : TextAlign.right,
          style: AppTextStyles.semiBold14(context).copyWith(
            color: AppColors.darkBlack,
          ),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 56.h,
          child: TextFormField(
            controller: controller,
            readOnly: readOnly,
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            textAlign: TextAlign.start,
            cursorColor: AppColors.primary,
            style: AppTextStyles.regular14(context).copyWith(
              color: valueColor ?? AppColors.darkBlack,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTextStyles.regular14(context).copyWith(
                color: AppColors.darkBlack.withValues(alpha: 0.5),
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: const BorderSide(color: _fieldBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: const BorderSide(color: _fieldBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectField({
    required String label,
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onSelected,
    required Color valueColor,
    required double arrowOpacity,
  }) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final String displayValue;
    final bool hasValue = value != null && value.trim().isNotEmpty;
    if (!hasValue) {
      displayValue = hint;
    } else {
      displayValue = value.trim();
    }

    return Column(
      crossAxisAlignment: isRtl ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Text(
          label,
          textAlign: isRtl ? TextAlign.right : TextAlign.left,
          style: AppTextStyles.semiBold14(context).copyWith(
            color: AppColors.darkBlack,
          ),
        ),
        SizedBox(height: 8.h),
        PopupMenuButton<String>(
          onSelected: onSelected,
          offset: Offset(0, 60.h),
          color: AppColors.white,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          itemBuilder: (context) => items
              .map(
                (item) => PopupMenuItem<String>(
                  value: item,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      item,
                      style: AppTextStyles.regular14(context).copyWith(
                        color: AppColors.darkBlack,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
          child: Container(
            height: 56.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: _fieldBorder),
            ),
            child: Row(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              children: [
                Expanded(
                  child: Text(
                    displayValue,
                    textAlign: isRtl ? TextAlign.right : TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.regular14(context).copyWith(
                      color: hasValue
                          ? valueColor
                          : AppColors.darkBlack.withValues(alpha: 0.4),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Opacity(
                  opacity: arrowOpacity,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18.sp,
                    color: AppColors.darkBlack,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
