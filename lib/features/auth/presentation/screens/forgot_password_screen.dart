import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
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

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final AuthCubit _authCubit;
  final TextEditingController _identifierController = TextEditingController();

  String _normalizePhoneNumber(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      return digits;
    }

    if (digits.startsWith('966')) {
      return '+$digits';
    }

    if (digits.startsWith('0')) {
      return '+966${digits.substring(1)}';
    }

    return '+966$digits';
  }

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
  }

  @override
  void dispose() {
    _identifierController.dispose();
    _authCubit.close();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    final identifier = _normalizePhoneNumber(_identifierController.text.trim());
    final validationError = AppValidator.validatePhoneNumber(identifier);
    if (validationError != null) {
      AppSnackBar.show(context, validationError, type: AppSnackBarType.warning);
      return;
    }

    final sent = await _authCubit.forgetPassword(nationalId: identifier);
    if (!sent || !mounted) {
      return;
    }

    Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: AuthOtpScreenArgs(
        identifier: identifier,
        flow: AuthOtpFlow.passwordReset,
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
                        SizedBox(height: 64.sp),
                        const SectionHeaderWidget(
                          title: 'استعادة كلمة المرور ',
                          subtitle: 'من فضلك أضف رقم الجوال فقط',
                          showLogo: false,
                        ),
                        CustomTextFormField(
                          controller: _identifierController,
                          label: AppStrings.mobileNumberLabel,
                          hint: AppStrings.mobileNumberHint,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: AppValidator.validatePhoneNumber,
                        ),
                        SizedBox(height: 64.sp),
                        CustomButton(
                          onPressed: state.status == AuthStatus.loading
                              ? () {}
                              : _onSubmit,
                          text: state.status == AuthStatus.loading
                              ? AppStrings.loading
                              : 'إرسال OTP',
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
