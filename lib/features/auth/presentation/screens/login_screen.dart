import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_text_form_field.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.isNavigateWithEntryPage = false});
  final bool isNavigateWithEntryPage;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final AuthCubit _authCubit;
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
    _identifierController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
  }

  @override
  void dispose() {
    _identifierController.removeListener(_updateButtonState);
    _passwordController.removeListener(_updateButtonState);
    _authCubit.close();
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {});
  }

  bool get _isFormValid {
    return _identifierController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>.value(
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
              AppStrings.loginSuccessMessage,
              type: AppSnackBarType.success,
              duration: const Duration(seconds: 2),
            );
            Future<void>.delayed(const Duration(milliseconds: 520), () {
              if (!context.mounted) return;
              Navigator.of(context).pushReplacementNamed(AppRoutes.loginSuccess);
            });
          }
        },
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: Padding(
                  padding: AppSpacing.pageHorizontal,
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.md),
                      CustomAppBar(
                        
                        showLogo: true,
                       showBackButton: widget.isNavigateWithEntryPage,
                        ),
                      SizedBox(height: 64.sp),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'مرحباً، بعودتك 👋',
                                style: AppTextStyles.semiBold24(context),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                'من فضلك أدخل بياناتك لتسجيل الدخول.',
                                style: AppTextStyles.regular14(
                                  context,
                                ).copyWith(color: AppColors.gray4),
                                textAlign: TextAlign.right,
                              ),
                              const SizedBox(height: AppSpacing.xxl),
                              CustomTextFormField(
                                controller: _identifierController,
                                label: 'رقم الهوية الوطنية / الإقامة',
                                hint: 'رقم الهوية الوطنية / الإقامة',
                              ),
                              const SizedBox(height: AppSpacing.md),
                              CustomTextFormField(
                                controller: _passwordController,
                                label: 'كلمة المرور',
                                hint: 'كلمة المرور',
                                obscureText: _obscurePassword,
                                prefixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.gray4,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Align(
                                alignment: Alignment.topRight,
                                child: GestureDetector(
                                  onTap: () {
                                    // Navigate to forgot password screen
                                  },
                                  child: Text(
                                    'نسيت كلمة المرور؟',
                                    style: AppTextStyles.medium14(
                                      context,
                                    ).copyWith(color: AppColors.secondary),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          CustomButton(
                            onPressed:
                                _isFormValid &&
                                    state.status != AuthStatus.loading
                                ? () {
                                    _authCubit.login(
                                      nationalId: _identifierController.text
                                          .trim(),
                                      password: _passwordController.text,
                                    );
                                  }
                                : () {},
                            text: state.status == AuthStatus.loading
                                ? AppStrings.loading
                                : 'تسجيل دخول',
                            backgroundColor: _isFormValid
                                ? AppColors.primary
                                : AppColors.gray2,
                            textColor: _isFormValid
                                ? AppColors.white
                                : AppColors.gray4,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                'ليس لديك حساب؟  ',
                                style: AppTextStyles.semiBold16(
                                  context,
                                ).copyWith(color: AppColors.darkBlack),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.register,
                                  );
                                },
                                child: Text(
                                  'سجل الآن',
                                  style: AppTextStyles.semiBold16(
                                    context,
                                  ).copyWith(color: AppColors.secondary),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xxl),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
