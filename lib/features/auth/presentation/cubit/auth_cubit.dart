import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import 'auth_state.dart';

/// Presentation layer state manager for auth flows.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       super(const AuthState());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;

  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    // TODO(dev): Implement login flow.
  }

  Future<void> register({
    required String email,
    required String phone,
    required String password,
  }) async {
    // TODO(dev): Implement register flow.
  }

  Future<void> verifyOtp({required String code}) async {
    // TODO(dev): Implement OTP verification flow.
  }

  Future<void> logout() async {
    // TODO(dev): Implement logout flow.
  }
}
