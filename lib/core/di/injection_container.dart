import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/auth/registration_flow_cache.dart';
import 'package:sparko/core/localization/locale_cubit.dart';
import 'package:sparko/core/network/network_info.dart';
import 'package:sparko/core/utils/constants.dart';
import 'package:sparko/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:sparko/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sparko/features/auth/domain/repository/auth_repository.dart';
import 'package:sparko/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/get_is_first_time_login_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/login_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/refresh_token_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/register_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/send_otp_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';

import '../network/api_client.dart';

final GetIt sl = GetIt.instance;

/// Registers app-wide dependencies.
Future<void> configureDependencies() async {
  // Core
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);

  sl.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<RegistrationFlowCache>(
    () => RegistrationFlowCache(),
  );
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        headers: <String, dynamic>{
          'Content-Type': 'application/json',
          'Accept': '*/*',
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          compact: true,
          error: true,
        ),
      );
    }

    return dio;
  });
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<Dio>()));
  sl.registerLazySingleton<NetworkInfo>(() => const NetworkInfoImpl());

  // Auth Feature
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );
  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<VerifyOtpUseCase>(
    () => VerifyOtpUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<SendOtpUseCase>(
    () => SendOtpUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<RefreshTokenUseCase>(
    () => RefreshTokenUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<ForgetPasswordUseCase>(
    () => ForgetPasswordUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<ResetPasswordUseCase>(
    () => ResetPasswordUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<GetIsFirstTimeLoginUseCase>(
    () => GetIsFirstTimeLoginUseCase(sl<AuthRepository>()),
  );
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUseCase>(),
      verifyOtpUseCase: sl<VerifyOtpUseCase>(),
      sendOtpUseCase: sl<SendOtpUseCase>(),
      forgetPasswordUseCase: sl<ForgetPasswordUseCase>(),
      resetPasswordUseCase: sl<ResetPasswordUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      getIsFirstTimeLoginUseCase: sl<GetIsFirstTimeLoginUseCase>(),
    ),
  );
}
