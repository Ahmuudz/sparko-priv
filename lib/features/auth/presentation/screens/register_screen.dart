import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/auth/registration_flow_cache.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/utils/app_validator.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_country_picker_field.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/custom_progress_bar.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';
import 'package:sparko/core/widgets/custom_text_form_field.dart';
import 'package:sparko/features/auth/domain/entities/trainee_registration_params.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/widgets/register_screen_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  late final AuthCubit _authCubit;

  bool _agreeToTerms = false;
  CountryOption _selectedCountry = kBasicDataCountries.first;

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
  }

  @override
  void dispose() {
    _authCubit.close();
    _nameController.dispose();
    _idController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    if (!_agreeToTerms) {
      AppSnackBar.show(
        context,
        AppStrings.termsRequiredMessage,
        type: AppSnackBarType.warning,
      );
      return;
    }

    _authCubit.register(
      TraineeRegistrationParams(
        fullName: _nameController.text.trim(),
        nationalId: _idController.text.trim(),
        countryCode: _selectedCountry.code,
        phoneNumber: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
        country: '',
        city: '',
        classification: 1,
        affiliationEntity: '',
        studySpecialization: '',
        interestedMajor: '',
        acceptTermsAndConditions: _agreeToTerms,
        gender: 0,
      ),
    );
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
              final id = state.user?.nationalId ?? '';
              if (id.isNotEmpty) {
                sl<RegistrationFlowCache>().nationalIdForOtp = id;
              }
              Navigator.pushNamed(context, AppRoutes.registrationsteptwo);
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: AppSpacing.pageHorizontal,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomAppBar(showBackButton: true),
                        const SizedBox(height: AppSizes.titleTopGap),
                        SectionHeaderWidget(
                          title: 'مرحبا بك في سباركو',
                          subtitle: 'أنشئ حسابك للبدء في رحلتك المهنية',
                        ),
                        const SizedBox(height: AppSizes.sectionGap),
                        const CustomProgressBar(
                          completedSteps: 1,
                          totalSteps: 3,
                        ),
                        const SizedBox(height: AppSizes.sectionGap),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: CustomTextFormField(
                                label: AppStrings.fullNameLabel,
                                hint: AppStrings.fullNameHint,
                                controller: _nameController,
                                validator: AppValidator.validateFullName,
                              ),
                            ),
                            const SizedBox(width: AppSizes.fieldGap),
                            Expanded(
                              child: CustomTextFormField(
                                label: AppStrings.nationalIdLabel,
                                hint: AppStrings.nationalIdHint,
                                controller: _idController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: AppValidator.validateSaudiId,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        Text(
                          AppStrings.mobileNumberLabel,
                          style: AppTextStyles.medium14(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomCountryPickerField(
                              country: _selectedCountry,
                              onChanged: (country) {
                                setState(() {
                                  _selectedCountry = country;
                                });
                              },
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: CustomTextFormField(
                                label: '',
                                hint: AppStrings.mobileNumberHint,
                                controller: _phoneController,
                                borderRadius: AppSizes.fieldRadius,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: AppValidator.validatePhoneNumber,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        CustomTextFormField(
                          label: AppStrings.emailLabel,
                          hint: AppStrings.emailHint,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            return AppValidator.validateEmail(value ?? '');
                          },
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        CustomTextFormField(
                          label: AppStrings.passwordLabel,
                          hint: AppStrings.passwordHint,
                          controller: _passwordController,
                          obscureText: true,
                          validator: (value) {
                            return AppValidator.validatePassword(value ?? '');
                          },
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        CustomTextFormField(
                          label: AppStrings.confirmPasswordLabel,
                          hint: AppStrings.confirmPasswordHint,
                          controller: _confirmPasswordController,
                          obscureText: true,
                          validator: (value) {
                            return AppValidator.validatePasswordConfirmation(
                              _passwordController.text,
                              value ?? '',
                            );
                          },
                          
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        BasicDataTermsRow(
                          isChecked: _agreeToTerms,
                          onChanged: (value) {
                            setState(() {
                              _agreeToTerms = value ?? false;
                            });
                          },
                          onTermsTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.termsAndConditions,
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        CustomNoteContainer(text: " تأكد من مطابقة اسمك لدينا في البطاقة الرقمية للوثائق الرسمية والهوية الوطنية."),

                        const SizedBox(height: AppSpacing.xxxl),
                        CustomButton(
                          onPressed: _onNextPressed,
                          text: state.status == AuthStatus.loading
                              ? AppStrings.createAccountLoading
                              : AppStrings.next,
                          height: AppSizes.primaryButtonHeight,
                          borderRadius: AppSizes.primaryButtonRadius,
                          leadingIcon: Icons.arrow_forward,
                          iconSize: AppSizes.nextButtonIconSize,
                          iconGap: AppSizes.nextButtonIconGap,
                          textStyle: AppTextStyles.medium18(
                            context,
                          ).copyWith(color: AppColors.white),
                        ),
                        const SizedBox(height: AppSpacing.huge),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

