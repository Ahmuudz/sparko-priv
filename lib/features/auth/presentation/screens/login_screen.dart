import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final AuthCubit _authCubit;
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _authCubit = sl<AuthCubit>();
  }

  @override
  void dispose() {
    _authCubit.close();
    _identifierController.dispose();
    _passwordController.dispose();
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
              const SnackBar(content: Text(AppStrings.loginSuccessMessage)),
            );
            Navigator.of(context).pushReplacementNamed(AppRoutes.entry);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.login)),
            body: Padding(
              padding: AppSpacing.pageHorizontal,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: _identifierController,
                    textAlign: TextAlign.right,
                    decoration: const InputDecoration(
                      hintText: AppStrings.loginIdentifierHint,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    textAlign: TextAlign.right,
                    decoration: const InputDecoration(
                      hintText: AppStrings.loginPasswordHint,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  FilledButton(
                    onPressed: state.status == AuthStatus.loading
                        ? null
                        : () {
                            _authCubit.login(
                              identifier: _identifierController.text.trim(),
                              password: _passwordController.text,
                            );
                          },
                    child: Text(
                      state.status == AuthStatus.loading
                          ? AppStrings.loading
                          : AppStrings.login,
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
