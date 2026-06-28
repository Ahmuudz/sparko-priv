import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/registration_step_three_data.dart';
import 'package:sparko/core/constants/registration_step_two_data.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_state.dart';
import 'package:sparko/features/profile/presentation/widgets/training_focus_card.dart';
import 'package:sparko/core/utils/constants.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/generated/l10n.dart';

class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({super.key});

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  static const Color _fieldBorder = Color(0xFFE2E8F0);
  static const Map<String, String> _classificationLabelToApi = <String, String>{
    'طالب جامعي': 'StudentUniversity',
    'طالب إمتياز (طبي / صحي)': 'MedicalIntern',
    'خريج': 'Graduate',
    'باحث عن عمل': 'JobSeeker',
    'موظف': 'Employee',
  };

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
  String _interestedMajor = '';
  bool _didApplyProfile = false;

  final RegistrationStepTwoData _stepTwoData = RegistrationStepTwoData();
  final RegistrationStepThreeData _stepThreeData = RegistrationStepThreeData();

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

  Future<void> _onUpdateData() async {
    final selectedMajor = _selectedMajor.trim();
    final success = await context.read<ProfileCubit>().updateDetails(
      fullName: _fullNameController.text.trim(),
      nationalId: _nationalIdController.text.trim(),
      phoneNumber: _mobileController.text.trim(),
      email: _emailController.text.trim(),
      country: _selectedCountry.trim(),
      city: _selectedCity.trim(),
      classification: _classificationApiValue(_selectedClassification),
      affiliationEntity: _affiliationController.text.trim(),
      studySpecialization: selectedMajor,
      interestedMajor: _isOtherMajorSelected
          ? (_interestedMajor.trim().isEmpty
                ? selectedMajor
                : _interestedMajor.trim())
          : selectedMajor,
    );

    if (!mounted || !success) return;
    AppSnackBar.show(
      context,
      S.of(context).dataUpdatedSuccess,
      type: AppSnackBarType.success,
    );
    Navigator.pop(context);
  }

  Future<void> _pickAndUploadAvatar() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (!mounted || result == null || result.files.isEmpty) {
      return;
    }
    final success = await context.read<ProfileCubit>().uploadAvatar(
      result.files.single,
    );
    if (!mounted || !success) return;
    AppSnackBar.show(
      context,
      S.of(context).dataUpdatedSuccess,
      type: AppSnackBarType.success,
    );
  }

  void _applyProfile(UserProfile profile) {
    _didApplyProfile = true;
    _fullNameController.text = profile.fullName;
    _nationalIdController.text = profile.nationalId;
    _mobileController.text = profile.phoneNumber;
    _emailController.text = profile.email;
    _affiliationController.text = profile.affiliationEntity;
    _spkIdController.text = profile.spkId?.trim().isNotEmpty == true
        ? profile.spkId!.trim()
        : 'SPK-U-2026-01';

    if (profile.country.trim().isNotEmpty) {
      _selectedCountry = profile.country.trim();
    }
    if (profile.city.trim().isNotEmpty) {
      _selectedCity = profile.city.trim();
    }
    if (profile.studySpecialization.trim().isNotEmpty) {
      _selectedMajor = profile.studySpecialization.trim();
    }
    if (profile.classification.trim().isNotEmpty) {
      _selectedClassification = _classificationLabel(profile.classification);
    }
    _interestedMajor = profile.interestedMajor;
    _isOtherMajorSelected =
        profile.interestedMajor.trim().isNotEmpty &&
        profile.interestedMajor.trim() != profile.studySpecialization.trim();
  }

  String _classificationApiValue(String label) {
    return _classificationLabelToApi[label] ?? label.trim();
  }

  String _classificationLabel(String value) {
    final trimmed = value.trim();
    return _classificationLabelToApi.entries
        .firstWhere(
          (entry) => entry.value == trimmed,
          orElse: () => MapEntry(trimmed, trimmed),
        )
        .key;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final profile = state.profile;
        if (!_didApplyProfile && profile != null) {
          setState(() => _applyProfile(profile));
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
                        onPressed: state.isSaving ? () {} : _onUpdateData,
                        text: state.isSaving
                            ? S.of(context).updatingAccountData
                            : S.of(context).updateData,
                        backgroundColor: AppColors.primary,
                        textColor: AppColors.white,
                        borderRadius: 16.r,
                        height: 56.h,
                        textStyle: AppTextStyles.semiBold16(
                          context,
                        ).copyWith(color: AppColors.white),
                      ),
                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAvatarSection() {
    final avatarUrl = context.watch<ProfileCubit>().state.profile?.avatarUrl;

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
            child: ClipOval(child: _buildAvatarImage(avatarUrl)),
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: GestureDetector(
              onTap: _pickAndUploadAvatar,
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

  Widget _buildAvatarImage(String? avatarUrl) {
    final url = avatarUrl?.trim();
    if (url != null && url.isNotEmpty) {
      final String fullUrl = url.startsWith('http')
          ? url
          : '${AppConstants.baseUrl}${url.startsWith('/') ? '' : '/'}$url';
      final token = sl<AuthTokenStorage>().accessToken;
      return Image.network(
        fullUrl,
        headers: token != null && token.isNotEmpty
            ? {'Authorization': 'Bearer $token'}
            : null,
        fit: BoxFit.cover,
        errorBuilder: (_, error, _) {
          if (kDebugMode) {
            debugPrint('Failed to load avatar image from: $fullUrl');
            debugPrint('Image loading error detail: $error');
          }
          return _buildAvatarPlaceholder();
        },
      );
    }
    return _buildAvatarPlaceholder();
  }

  Widget _buildAvatarPlaceholder() {
    return Container(
      color: AppColors.gray2,
      child: Center(
        child: Icon(
          Icons.person,
          color: AppColors.gray4,
          size: 50.w,
        ),
      ),
    );
  }

  Widget _buildAccountFields() {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: isRtl
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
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
                  'مصر',
                  'الإمارات العربية المتحدة',
                  'الكويت',
                  'قطر',
                  'عمان',
                  'البحرين',
                  'الأردن',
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
                items:
                    _stepTwoData.countryCities[_selectedCountry] ??
                    const ['الرياض', 'جدة', 'الدمام', 'مكة المكرمة'],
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
          items: _stepTwoData.classifications,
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
          items:
              _stepTwoData.countryEntities[_selectedCountry] ??
              const ['جامعة الملك سعود', 'جامعة الملك عبدالعزيز', 'أخرى'],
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
          items: _stepThreeData.majors,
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
      crossAxisAlignment: isRtl
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          S.of(context).trainingFocus,
          textAlign: isRtl ? TextAlign.right : TextAlign.left,
          style: AppTextStyles.semiBold14(
            context,
          ).copyWith(color: AppColors.darkBlack),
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
      crossAxisAlignment: isRtl
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          label,
          textAlign: isRtl ? TextAlign.left : TextAlign.right,
          style: AppTextStyles.semiBold14(
            context,
          ).copyWith(color: AppColors.darkBlack),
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
            style: AppTextStyles.regular14(
              context,
            ).copyWith(color: valueColor ?? AppColors.darkBlack),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTextStyles.regular14(
                context,
              ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5)),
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
      crossAxisAlignment: isRtl
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          label,
          textAlign: isRtl ? TextAlign.right : TextAlign.left,
          style: AppTextStyles.semiBold14(
            context,
          ).copyWith(color: AppColors.darkBlack),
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
                      style: AppTextStyles.regular14(
                        context,
                      ).copyWith(color: AppColors.darkBlack),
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
