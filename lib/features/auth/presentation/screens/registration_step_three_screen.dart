import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/auth/registration_flow_cache.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/constants/registration_step_three_data.dart';
import 'package:sparko/core/constants/registration_step_two_data.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/features/auth/domain/entities/trainee_registration_params.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';
import 'package:sparko/features/auth/presentation/models/password_reset_flow_args.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_dropdown_field.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/custom_progress_bar.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';
import 'package:sparko/core/widgets/custom_selection_card.dart';

class RegistrationStepThreeScreen extends StatefulWidget {
  const RegistrationStepThreeScreen({super.key});

  @override
  State<RegistrationStepThreeScreen> createState() =>
      _RegistrationStepThreeScreenState();
}

class _RegistrationStepThreeScreenState
    extends State<RegistrationStepThreeScreen> {
  final RegistrationStepThreeData _data = RegistrationStepThreeData();
  late final AuthCubit _authCubit;
  String? _majorError;
  String? _trainingFocusError;

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
    final cache = sl<RegistrationFlowCache>();
    if (cache.studySpecialization != null) {
      _data.selectedMajor = cache.studySpecialization;
    }
    if (cache.studySpecialization != null && cache.interestedMajor != null) {
      if (cache.interestedMajor == cache.studySpecialization) {
        _data.selectedTrainingFocus = 0;
      } else {
        final focusIndex = _data.trainingFocusOptions.indexWhere(
          (option) => option.title == cache.interestedMajor,
        );
        _data.selectedTrainingFocus = focusIndex >= 0 ? focusIndex : 1;
      }
    }
  }

  @override
  void dispose() {
    _authCubit.close();
    super.dispose();
  }

  TraineeRegistrationParams? _buildRegistrationParams() {
    final cache = sl<RegistrationFlowCache>();
    final fullName = cache.fullName?.trim() ?? '';
    final nationalId = cache.nationalId?.trim() ?? '';
    final countryCode = cache.countryCode?.trim() ?? '';
    final phoneNumber = cache.phoneNumber?.trim() ?? '';
    final email = cache.email?.trim() ?? '';
    final password = cache.password ?? '';
    final confirmPassword = cache.confirmPassword ?? '';
    final country = cache.country?.trim() ?? '';
    final city = cache.city?.trim() ?? '';
    final affiliationEntity = cache.affiliationEntity?.trim() ?? '';
    final studySpecialization = _data.selectedMajor?.trim() ?? '';
    final trainingFocus = _data.selectedTrainingFocus;

    if (fullName.isEmpty ||
        nationalId.isEmpty ||
        countryCode.isEmpty ||
        phoneNumber.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        country.isEmpty ||
        city.isEmpty ||
        affiliationEntity.isEmpty ||
        studySpecialization.isEmpty ||
        trainingFocus == null) {
      return null;
    }

    final interestedMajor = trainingFocus == 0
        ? studySpecialization
        : _data.trainingFocusOptions[trainingFocus].title;

    cache.saveStepThree(
      studySpecialization: studySpecialization,
      interestedMajor: interestedMajor,
    );

    return TraineeRegistrationParams(
      fullName: fullName,
      nationalId: nationalId,
      countryCode: countryCode,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      country: country,
      city: city,
      classification: RegistrationStepTwoData.classificationApiValue(
        cache.classificationLabel,
      ),
      affiliationEntity: affiliationEntity,
      studySpecialization: studySpecialization,
      interestedMajor: interestedMajor,
      acceptTermsAndConditions: cache.acceptTermsAndConditions,
      gender: 0,
    );
  }

  void _validateAndSubmit() {
    final String? majorErr =
        (_data.selectedMajor == null || _data.selectedMajor!.trim().isEmpty)
        ? AppStrings.validationRegistrationMajorRequired
        : null;
    final String? focusErr = _data.selectedTrainingFocus == null
        ? AppStrings.validationRegistrationTrainingFocusRequired
        : null;

    setState(() {
      _majorError = majorErr;
      _trainingFocusError = focusErr;
    });

    if (majorErr != null || focusErr != null) {
      return;
    }

    final params = _buildRegistrationParams();
    if (params == null) {
      AppSnackBar.show(
        context,
        AppStrings.genericError,
        type: AppSnackBarType.error,
      );
      return;
    }

    _authCubit.register(params);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocProvider<AuthCubit>.value(
        value: _authCubit,
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.error) {
              AppSnackBar.show(
                context,
                state.message ?? AppStrings.genericError,
                type: AppSnackBarType.error,
              );
            }
            if (state.status == AuthStatus.success) {
              final id =
                  state.user?.nationalId ??
                  sl<RegistrationFlowCache>().nationalId ??
                  '';
              if (id.isNotEmpty) {
                sl<RegistrationFlowCache>().nationalIdForOtp = id;
              }
              Navigator.pushNamed(
                context,
                AppRoutes.otp,
                arguments: AuthOtpScreenArgs(
                  identifier: id,
                  flow: AuthOtpFlow.registration,
                ),
              );
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: AppSpacing.pageHorizontal,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomAppBar(
                        showBackButton: true,
                        showLogo: false,
                        onBack: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: AppSizes.titleTopGap),
                      const SectionHeaderWidget(
                        title: 'مرحباً بك في سباركو ',
                        subtitle: 'أنشئ حسابك للبدء في رحلتك المهنية',
                      ),
                      const CustomProgressBar(
                        completedSteps: 3,
                        totalSteps: 3,
                        activeColor: AppColors.primary,
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
                      CustomDropdownField(
                        label: 'التخصص الدراسي',
                        hint: 'التخصص الدراسي',
                        value: _data.selectedMajor ?? '',
                        items: _data.majors,
                        errorText: _majorError,
                        onSelected: (value) {
                          if (value != null) {
                            setState(() {
                              _data.selectedMajor = value;
                              _majorError = null;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      Text(
                        'تُركز التدريب على',
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(color: AppColors.darkBlack),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _buildTrainingFocusOptions(),
                      if (_trainingFocusError != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          _trainingFocusError!,
                          style: AppTextStyles.regular12(context).copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      SizedBox(height: 16.sp),
                      const CustomNoteContainer(
                        text: 'تخصيص عرض الفرص التدريبية بما يناسبك في Sparko',
                      ),
                      SizedBox(height: 48.sp),
                      CustomButton(
                        text: state.status == AuthStatus.loading
                            ? AppStrings.createAccountLoading
                            : 'إنشاء الحساب',
                        textStyle: AppTextStyles.semiBold16(
                          context,
                        ).copyWith(color: AppColors.white),
                        height: AppSizes.primaryButtonHeight,
                        borderRadius: AppSizes.primaryButtonRadius,
                        onPressed: state.status == AuthStatus.loading
                            ? () {}
                            : _validateAndSubmit,
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTrainingFocusOptions() {
    final options = _data.trainingFocusOptions;
    return Row(
      children: [
        for (int index = 0; index < options.length; index++) ...[
          if (index > 0) const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: CustomSelectionCard(
              title: options[index].title,
              subtitle: options[index].subtitle,
              isSelected: _data.selectedTrainingFocus == index,
              onTap: () {
                setState(() {
                  _data.selectedTrainingFocus = index;
                  _trainingFocusError = null;
                });
              },
            ),
          ),
        ],
      ],
    );
  }
}
