import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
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
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      final user = await _loginUseCase(
        identifier: identifier,
        password: password,
      );
      emit(
        state.copyWith(status: AuthStatus.success, user: user, message: null),
      );
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }

  Future<void> register({
    required String email,
    required String phone,
    required String password,
    required String nationalId,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      final user = await _registerUseCase(
        email: email,
        phone: phone,
        password: password,
        nationalId: nationalId,
      );
      emit(
        state.copyWith(status: AuthStatus.success, user: user, message: null),
      );
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }

  Future<void> verifyOtp({required String code}) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _verifyOtpUseCase(code: code);
      emit(
        state.copyWith(
          status: AuthStatus.success,
          message: 'OTP verification completed',
        ),
      );
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      emit(const AuthState(status: AuthStatus.initial));
    } catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.toString()));
    }
  }
}
