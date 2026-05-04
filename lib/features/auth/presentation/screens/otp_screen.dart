import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late final AuthCubit _authCubit;
  final TextEditingController _otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
  }

  @override
  void dispose() {
    _authCubit.close();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>.value(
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
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.otpSuccessMessage)),
            );
            Navigator.of(context).pushReplacementNamed(AppRoutes.entry);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.verifyOtp)),
            body: Padding(
              padding: AppSpacing.pageHorizontal,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: _otpController,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: AppStrings.otpCodeHint,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  FilledButton(
                    onPressed: state.status == AuthStatus.loading
                        ? null
                        : () {
                            _authCubit.verifyOtp(
                              code: _otpController.text.trim(),
                            );
                          },
                    child: Text(
                      state.status == AuthStatus.loading
                          ? AppStrings.loading
                          : AppStrings.verifyOtp,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
