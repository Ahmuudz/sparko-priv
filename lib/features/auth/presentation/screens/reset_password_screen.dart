import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';
import 'package:sparko/core/widgets/custom_text_form_field.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';
import 'package:sparko/features/auth/presentation/models/password_reset_flow_args.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.args});

  final ResetPasswordScreenArgs args;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late final AuthCubit _authCubit;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _authCubit.close();
    super.dispose();
  }

  void _submit() {
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    final passwordError = AppValidator.validatePassword(password);
    final confirmError = AppValidator.validatePasswordConfirmation(
      password,
      confirmPassword,
    );

    if (passwordError != null) {
      AppSnackBar.show(context, passwordError, type: AppSnackBarType.warning);
      return;
    }

    if (confirmError != null) {
      AppSnackBar.show(context, confirmError, type: AppSnackBarType.warning);
      return;
    }

    _authCubit.resetPassword(
      nationalId: widget.args.identifier,
      newPassword: password,
      otp: widget.args.otp,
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
              AppSnackBar.show(
                context,
                'تم تغيير كلمة المرور بنجاح',
                type: AppSnackBarType.success,
                duration: const Duration(seconds: 2),
              );
              Future<void>.delayed(const Duration(milliseconds: 500), () {
                if (!context.mounted) return;
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
              });
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: AppSpacing.pageHorizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomAppBar(showBackButton: true, showLogo: false),
                        SizedBox(height: 72.sp),
                        const SectionHeaderWidget(
                          title: 'إنشاء كلمة مرور جديدة ',
                          subtitle: 'أدخل كلمة مرور جديدة لحسابك',
                          showLogo: false,
                          showSubtitle: false,
                        ),
                        CustomTextFormField(
                          controller: _passwordController,
                          label: AppStrings.passwordLabel,
                          hint: AppStrings.passwordHint,
                          obscureText: true,
                          validator: AppValidator.validatePassword,
                        ),
                        SizedBox(height: AppSpacing.xl.sp),
                        CustomTextFormField(
                          controller: _confirmPasswordController,
                          label: AppStrings.confirmPasswordLabel,
                          hint: AppStrings.confirmPasswordHint,
                          obscureText: true,
                          validator: (value) {
                            return AppValidator.validatePasswordConfirmation(
                              _passwordController.text,
                              value ?? '',
                            );
                          },
                        ),
                        SizedBox(height: 72.sp),
                        CustomButton(
                          onPressed: state.status == AuthStatus.loading
                              ? () {}
                              : _submit,
                          text: state.status == AuthStatus.loading
                              ? AppStrings.loading
                              : 'تغيير كلمة المرور',
                          height: AppSizes.primaryButtonHeight,
                          borderRadius: AppSizes.primaryButtonRadius,
                          textStyle: AppTextStyles.semiBold16(
                            context,
                          ).copyWith(color: AppColors.white),
                        ),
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
