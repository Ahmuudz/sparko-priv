import 'dart:async';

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
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';
import 'package:sparko/features/auth/presentation/models/password_reset_flow_args.dart';
import 'package:sparko/features/auth/presentation/widgets/otp_input_field.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.args});

  final AuthOtpScreenArgs args;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late final AuthCubit _authCubit;
  String _otpCode = '';

  static const int _resendDurationSeconds = 62;
  late Timer _resendTimer;
  int _remainingSeconds = _resendDurationSeconds;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
    _startResendTimer();
  }

  void _startResendTimer() {
    _remainingSeconds = _resendDurationSeconds;
    _canResend = false;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        if (mounted) {
          setState(() {
            _canResend = true;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _remainingSeconds--;
          });
        }
      }
    });
  }

  String get _formattedTime {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  String get _identifier => widget.args.identifier.trim();

  bool get _isResetFlow => widget.args.flow == AuthOtpFlow.passwordReset;

  Future<void> _onResend() async {
    if (!_canResend) return;
    if (_identifier.isEmpty) {
      AppSnackBar.show(
        context,
        AppStrings.otpNationalIdMissingResend,
        type: AppSnackBarType.warning,
      );
      return;
    }
    if (_isResetFlow) {
      final sent = await _authCubit.forgetPassword(nationalId: _identifier);
      if (!sent) {
        return;
      }
    } else {
      _authCubit.sendOtp(nationalId: _identifier);
    }
    _startResendTimer();
    setState(() {});
  }

  void _onVerify() {
    if (_otpCode.length < 6) return;
    if (_identifier.isEmpty) {
      AppSnackBar.show(
        context,
        AppStrings.otpNationalIdMissingVerify,
        type: AppSnackBarType.warning,
      );
      return;
    }

    if (_isResetFlow) {
      Navigator.of(context).pushReplacementNamed(
        AppRoutes.resetPassword,
        arguments: ResetPasswordScreenArgs(
          identifier: _identifier,
          otp: _otpCode,
        ),
      );
      return;
    }

    _authCubit.verifyOtp(nationalId: _identifier, otp: _otpCode);
  }

  @override
  void dispose() {
    _resendTimer.cancel();
    _authCubit.close();
    super.dispose();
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
              if (!_isResetFlow) {
                AppSnackBar.show(
                  context,
                  AppStrings.otpSuccessMessage,
                  type: AppSnackBarType.success,
                  duration: const Duration(seconds: 2),
                );
                Future<void>.delayed(const Duration(milliseconds: 480), () {
                  if (!context.mounted) return;
                  Navigator.of(
                    context,
                  ).pushReplacementNamed(AppRoutes.registrationsuccess);
                });
              }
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
                        CustomAppBar(
                          showBackButton: true,
                          rightArrow: false,
                          showLogo: false,
                        ),

                        SizedBox(height: 64.sp),

                        Text(
                          _isResetFlow ? 'أضف رسالة التأكيد' : 'تفعيل الحساب',
                          style: AppTextStyles.semiBold24(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                        ),

                        SizedBox(height: AppSpacing.xs.sp),

                        _isResetFlow
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    'قمنا بإرسال رسالة إلى رقم الجوال',
                                    style: AppTextStyles.regular14(
                                      context,
                                    ).copyWith(color: AppColors.gray4),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text(
                                      ' (تعديل)',
                                      style: AppTextStyles.semiBold14(context)
                                          .copyWith(
                                            color: const Color(0xFF00518B),
                                          ),
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                '“يصلك رمز التفعيل على رقم الجوال”',
                                style: AppTextStyles.regular14(
                                  context,
                                ).copyWith(color: AppColors.gray4),
                              ),

                        SizedBox(height: 32.sp),

                        OtpInputField(
                          digitCount: 6,
                          onChanged: (code) {
                            setState(() {
                              _otpCode = code;
                            });
                          },
                          onCompleted: (code) {
                            _otpCode = code;
                          },
                        ),

                        SizedBox(height: 16.sp),

                        SizedBox(height: 32.sp),

                        // Resend area: show countdown and enable resend when ready
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _canResend
                                  ? 'لم يصلك الرمز؟'
                                  : 'إعادة الإرسال بعد $_formattedTime',
                              style: AppTextStyles.regular14(
                                context,
                              ).copyWith(color: AppColors.gray4),
                            ),
                            SizedBox(width: 8.sp),
                            TextButton(
                              onPressed: _canResend ? _onResend : null,
                              child: Text(
                                'إعادة الإرسال',
                                style: AppTextStyles.semiBold14(context)
                                    .copyWith(
                                      color: _canResend
                                          ? AppColors.primary
                                          : AppColors.gray4,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        CustomButton(
                          onPressed: state.status == AuthStatus.loading
                              ? () {}
                              : _onVerify,
                          text: state.status == AuthStatus.loading
                              ? AppStrings.loading
                              : (_isResetFlow ? 'إرسال' : 'تأكيد التفعيل'),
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
