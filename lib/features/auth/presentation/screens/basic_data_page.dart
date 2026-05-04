import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/constants/app_sizes.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/widgets/basic_data_widgets.dart';

class BasicDataPage extends StatefulWidget {
  const BasicDataPage({super.key});

  @override
  State<BasicDataPage> createState() => _BasicDataPageState();
}

class _BasicDataPageState extends State<BasicDataPage> {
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppStrings.termsRequiredMessage),
          backgroundColor: AppColors.primary,
        ),
      );
      return;
    }

    _authCubit.register(
      email: _emailController.text.trim(),
      phone: '${_selectedCountry.code}${_phoneController.text.trim()}',
      password: _passwordController.text,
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
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message ?? AppStrings.genericError),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }

            if (state.status == AuthStatus.success) {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const RegistrationSuccessScreen(),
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BasicDataHeader(
                          onBackPressed: () => Navigator.popAndPushNamed(
                            context,
                            AppRoutes.termsAndConditions,
                          ),
                        ),
                        const SizedBox(height: AppSizes.titleTopGap),
                        const BasicDataIntro(),
                        const SizedBox(height: AppSizes.sectionGap),
                        const BasicDataProgressIndicator(activeSegments: 1),
                        const SizedBox(height: AppSizes.sectionGap),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: BasicDataFormField(
                                label: AppStrings.fullNameLabel,
                                hint: AppStrings.fullNameHint,
                                controller: _nameController,
                                validator: (value) =>
                                    value == null || value.isEmpty
                                    ? AppStrings.nameRequired
                                    : null,
                              ),
                            ),
                            const SizedBox(width: AppSizes.fieldGap),
                            Expanded(
                              child: BasicDataFormField(
                                label: AppStrings.nationalIdLabel,
                                hint: AppStrings.nationalIdHint,
                                controller: _idController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppStrings.nationalIdRequired;
                                  }
                                  if (value.length < 10) {
                                    return AppStrings.nationalIdLengthInvalid;
                                  }
                                  return null;
                                },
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
                            CountryPickerField(
                              country: _selectedCountry,
                              onChanged: (country) {
                                setState(() {
                                  _selectedCountry = country;
                                });
                              },
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: BasicDataFormField(
                                label: '',
                                hint: AppStrings.mobileNumberHint,
                                controller: _phoneController,
                                borderRadius: AppSizes.fieldRadius,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppStrings.mobileNumberRequired;
                                  }
                                  if (value.length < 9) {
                                    return AppStrings.mobileNumberLengthInvalid;
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        BasicDataFormField(
                          label: AppStrings.emailLabel,
                          hint: AppStrings.emailHint,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.emailRequired;
                            }

                            final emailRegExp = RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            );
                            if (!emailRegExp.hasMatch(value)) {
                              return AppStrings.emailInvalid;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        BasicDataFormField(
                          label: AppStrings.passwordLabel,
                          hint: AppStrings.passwordHint,
                          controller: _passwordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.length < 8) {
                              return AppStrings.passwordLengthInvalid;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSizes.fieldGap),
                        BasicDataFormField(
                          label: AppStrings.confirmPasswordLabel,
                          hint: AppStrings.confirmPasswordHint,
                          controller: _confirmPasswordController,
                          obscureText: true,
                          validator: (value) {
                            if (value != _passwordController.text) {
                              return AppStrings.confirmPasswordMismatch;
                            }
                            return null;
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
                        const SizedBox(height: AppSpacing.xxxl),
                        CustomButton(
                          onPressed: state.status == AuthStatus.loading
                              ? () {}
                              : _onNextPressed,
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

class RegistrationSuccessScreen extends StatelessWidget {
  const RegistrationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.registrationSuccessTitle)),
      body: const Center(child: Text(AppStrings.registrationSuccessMessage)),
    );
  }
}
