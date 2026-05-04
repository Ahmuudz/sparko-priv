import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:sparko/core/network/network_info.dart';
import 'package:sparko/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:sparko/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sparko/features/auth/domain/repository/auth_repository.dart';
import 'package:sparko/features/auth/domain/usecases/login_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/register_usecase.dart';
import 'package:sparko/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sparko/features/auth/presentation/cubit/auth_cubit.dart';

import '../network/api_client.dart';

final GetIt sl = GetIt.instance;

/// Registers app-wide dependencies.
Future<void> configureDependencies() async {
  // Core
  sl.registerLazySingleton<Dio>(() => Dio());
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
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUseCase>(),
      verifyOtpUseCase: sl<VerifyOtpUseCase>(),
    ),
  );
}
