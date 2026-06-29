import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';
import '../../domain/entities/trainee_registration_params.dart';
import '../../domain/usecases/forget_password_usecase.dart';
import '../../domain/usecases/get_is_first_time_login_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/send_otp_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import 'auth_state.dart';

/// Presentation layer state manager for auth flows.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required SendOtpUseCase sendOtpUseCase,
    required ForgetPasswordUseCase forgetPasswordUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required LogoutUseCase logoutUseCase,
    required GetIsFirstTimeLoginUseCase getIsFirstTimeLoginUseCase,
    required AlertsCubit alertsCubit,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       _sendOtpUseCase = sendOtpUseCase,
       _forgetPasswordUseCase = forgetPasswordUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       _logoutUseCase = logoutUseCase,
       _getIsFirstTimeLoginUseCase = getIsFirstTimeLoginUseCase,
       _alertsCubit = alertsCubit,
       super(const AuthState());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final SendOtpUseCase _sendOtpUseCase;
  final ForgetPasswordUseCase _forgetPasswordUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetIsFirstTimeLoginUseCase _getIsFirstTimeLoginUseCase;
  final AlertsCubit _alertsCubit;

  Future<void> login({
    required String nationalId,
    required String password,
    bool acceptTermsAndConditions = true,
  }) async {
    emit(const AuthState(status: AuthStatus.loading));
    try {
      final user = await _loginUseCase(
        nationalId: nationalId,
        password: password,
        acceptTermsAndConditions: acceptTermsAndConditions,
      );
      final accessToken = user.accessToken;
      if (accessToken == null || accessToken.isEmpty) {
        throw const ServerException('Missing access token');
      }
      final authProfile = await _getIsFirstTimeLoginUseCase(
        accessToken: accessToken,
      );
      await _alertsCubit.initializeForSession();
      emit(
        AuthState(
          status: AuthStatus.success,
          user: user,
          isFirstTimeLogin: authProfile.isFirstTimeLogin,
          userStatus: authProfile.status,
          isRegistrationComplete: authProfile.isRegistrationComplete,
        ),
      );
    } on AppException catch (error) {
      emit(AuthState(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        AuthState(status: AuthStatus.error, message: AppStrings.genericError),
      );
    }
  }

  Future<void> register(TraineeRegistrationParams params) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      final user = await _registerUseCase(params);
      emit(
        state.copyWith(status: AuthStatus.success, user: user, message: null),
      );
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }

  Future<void> verifyOtp({
    required String nationalId,
    required String otp,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _verifyOtpUseCase(nationalId: nationalId, otp: otp);
      emit(state.copyWith(status: AuthStatus.success, message: null));
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }

  Future<void> sendOtp({required String nationalId}) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _sendOtpUseCase(nationalId: nationalId);
      emit(state.copyWith(status: AuthStatus.initial, message: null));
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }

  Future<bool> forgetPassword({required String nationalId}) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _forgetPasswordUseCase(nationalId: nationalId);
      emit(state.copyWith(status: AuthStatus.initial, message: null));
      return true;
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
      return false;
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
      return false;
    }
  }

  Future<void> resetPassword({
    required String nationalId,
    required String newPassword,
    required String otp,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _resetPasswordUseCase(
        nationalId: nationalId,
        newPassword: newPassword,
        otp: otp,
      );
      emit(state.copyWith(status: AuthStatus.success, message: null));
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }

  Future<void> logout({String? accessToken}) async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    try {
      await _alertsCubit.shutdownSession();
      await _logoutUseCase(accessToken: accessToken);
      emit(const AuthState(status: AuthStatus.initial));
    } on AppException catch (error) {
      emit(state.copyWith(status: AuthStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }
}
