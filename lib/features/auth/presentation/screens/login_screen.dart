import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_section_header.dart';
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
  String? _loginError;

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
    _identifierController.addListener(_onFieldChanged);
    _passwordController.addListener(_onFieldChanged);
  }

  @override
  void dispose() {
    _identifierController.removeListener(_onFieldChanged);
    _passwordController.removeListener(_onFieldChanged);
    _authCubit.close();
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onFieldChanged() {
    setState(() {
      // Clear login error when user starts editing
      if (_loginError != null) {
        _loginError = null;
      }
    });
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
            setState(() {
              _loginError = state.message?.isNotEmpty == true
                  ? state.message
                  : 'تعذر التحقق من بيانات الدخول، يرجى مراجعتها والمحاولة مرة أخرى.';
            });
          }
          if (state.status == AuthStatus.success) {
            final userStatus = state.userStatus?.toLowerCase();
            if (userStatus == 'pending' ||
                userStatus == 'waiting' ||
                userStatus == 'waitingforapprove') {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.waitingForApproveScreen,
                (route) => false,
              );
            } else if (userStatus == 'rejected') {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.rejectedScreen,
                (route) => false,
              );
            } else {
              final targetRoute = state.isFirstTimeLogin == true
                  ? AppRoutes.intro
                  : AppRoutes.dashboard;
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(targetRoute, (route) => false);
            }
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.white,
            body: SafeArea(
              child: Padding(
                padding: AppSpacing.pageHorizontal,
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.md),
                    CustomAppBar(
                      showLogo: false,
                      showBackButton: widget.isNavigateWithEntryPage,
                    ),
                    SizedBox(height: 64.sp),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.only(top: 80.sp),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SectionHeaderWidget(
                                title: "اهلاً بعودتك إلى منظومة ",
                                subtitle:
                                    "يرجى إدخال بيانات الدخول للوصول إلى حسابك المهني",
                                showLogo: false,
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
                                errorText: _loginError,
                                suffixIcon: IconButton(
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
                              SizedBox(height: 45.sp),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.forgotPassword,
                                    );
                                  },
                                  child: Text(
                                    'هل نسيت كلمة المرور؟',
                                    style: AppTextStyles.semiBold13(
                                      context,
                                    ).copyWith(color: AppColors.primary),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        CustomButton(
                          onPressed:
                              _isFormValid && state.status != AuthStatus.loading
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
                              style: AppTextStyles.semiBold13(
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
                                ' أنشئ حسابك الآن',
                                style: AppTextStyles.semiBold13(
                                  context,
                                ).copyWith(color: AppColors.primary),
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
          );
        },
      ),
    );
  }
}
