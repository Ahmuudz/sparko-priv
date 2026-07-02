import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/auth/registration_flow_cache.dart';
import 'package:sparko/core/localization/locale_cubit.dart';
import 'package:sparko/core/network/api_client.dart';
import 'package:sparko/core/network/api_error_mapper.dart';
import 'package:sparko/core/network/auth_interceptor.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/network/network_info.dart';
import 'package:sparko/features/auth/data/datasource/auth_api_service.dart';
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
import 'package:sparko/features/profile/data/datasource/profile_api_service.dart';
import 'package:sparko/features/profile/data/datasource/profile_remote_data_source.dart';
import 'package:sparko/features/profile/data/repository/profile_repository_impl.dart';
import 'package:sparko/features/profile/domain/repository/profile_repository.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sparko/features/profile/presentation/cubit/create_ticket_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/ticket_details_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_cubit.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_api_service.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_remote_data_source.dart';
import 'package:sparko/features/select_training_flow/data/repository/training_applications_repository_impl.dart';
import 'package:sparko/features/select_training_flow/domain/repository/training_applications_repository.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/virtual_card_cubit.dart';
import 'package:sparko/features/tasks/data/datasource/tasks_api_service.dart';
import 'package:sparko/features/tasks/data/datasource/tasks_remote_data_source.dart';
import 'package:sparko/features/tasks/data/repository/tasks_repository_impl.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';
import 'package:sparko/features/tasks/domain/usecases/get_task_details_usecase.dart';
import 'package:sparko/features/tasks/domain/usecases/get_tasks_history_days_usecase.dart';
import 'package:sparko/features/tasks/domain/usecases/get_day_timeline_usecase.dart';
import 'package:sparko/features/tasks/domain/usecases/submit_task_usecase.dart';
import 'package:sparko/features/tasks/presentation/cubit/daily_tasks_list_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/task_details_cubit.dart';
import 'package:sparko/features/tasks/domain/usecases/get_programs_progress_usecase.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:sparko/features/home/data/datasource/home_api_service.dart';
import 'package:sparko/features/home/data/datasource/home_remote_data_source.dart';
import 'package:sparko/features/home/data/repository/home_repository_impl.dart';
import 'package:sparko/features/home/domain/repository/home_repository.dart';
import 'package:sparko/features/home/domain/usecases/get_home_summary_usecase.dart';
import 'package:sparko/features/home/presentation/cubit/home_cubit.dart';
import 'package:sparko/features/alerts/data/datasource/alerts_api_service.dart';
import 'package:sparko/features/alerts/data/datasource/alerts_remote_data_source.dart';
import 'package:sparko/features/alerts/data/repository/alerts_repository_impl.dart';
import 'package:sparko/features/alerts/data/services/notifications_realtime_service.dart';
import 'package:sparko/features/alerts/domain/repository/alerts_repository.dart';
import 'package:sparko/features/alerts/domain/usecases/alerts_usecases.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';

final GetIt sl = GetIt.instance;

/// Registers app-wide dependencies.
Future<void> configureDependencies() async {
  // Core
  final navigatorKey = GlobalKey<NavigatorState>();
  sl.registerSingleton<GlobalKey<NavigatorState>>(navigatorKey);

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);

  sl.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<RegistrationFlowCache>(
    () => RegistrationFlowCache(),
  );

  sl.registerLazySingleton<AuthTokenStorage>(
    () => AuthTokenStorage(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<AuthInterceptor>(
    () => AuthInterceptor(sl<AuthTokenStorage>()),
  );
  sl.registerLazySingleton<ApiErrorMapper>(() => const ApiErrorMapper());
  sl.registerLazySingleton<Dio>(
    () => ApiClient.createDio(
      authInterceptor: sl<AuthInterceptor>(),
      errorMapper: sl<ApiErrorMapper>(),
    ),
  );
  sl.registerLazySingleton<NetworkInfo>(() => const NetworkInfoImpl());

  // Auth Feature
  sl.registerLazySingleton<AuthApiService>(() => AuthApiService(sl<Dio>()));
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () =>
        AuthRemoteDataSourceImpl(sl<AuthApiService>(), sl<AuthTokenStorage>()),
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
      alertsCubit: sl<AlertsCubit>(),
    ),
  );

  // Profile Feature
  sl.registerLazySingleton<ProfileApiService>(
    () => ProfileApiService(sl<Dio>()),
  );
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<ProfileApiService>()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetCurrentProfileUseCase>(
    () => GetCurrentProfileUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UpdateProfileLanguageUseCase>(
    () => UpdateProfileLanguageUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UploadProfileAvatarUseCase>(
    () => UploadProfileAvatarUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UpdateProfileDetailsUseCase>(
    () => UpdateProfileDetailsUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UpdateProfileNotificationsUseCase>(
    () => UpdateProfileNotificationsUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<UpdateProfilePrivacyUseCase>(
    () => UpdateProfilePrivacyUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<GetSupportTicketsUseCase>(
    () => GetSupportTicketsUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<GetSupportTicketDetailsUseCase>(
    () => GetSupportTicketDetailsUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<CreateSupportTicketUseCase>(
    () => CreateSupportTicketUseCase(sl<ProfileRepository>()),
  );
  sl.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      getCurrentProfileUseCase: sl<GetCurrentProfileUseCase>(),
      updateLanguageUseCase: sl<UpdateProfileLanguageUseCase>(),
      uploadAvatarUseCase: sl<UploadProfileAvatarUseCase>(),
      updateDetailsUseCase: sl<UpdateProfileDetailsUseCase>(),
      updateNotificationsUseCase: sl<UpdateProfileNotificationsUseCase>(),
      updatePrivacyUseCase: sl<UpdateProfilePrivacyUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      alertsCubit: sl<AlertsCubit>(),
    ),
  );
  sl.registerFactory<SupportTicketsCubit>(
    () => SupportTicketsCubit(
      getSupportTicketsUseCase: sl<GetSupportTicketsUseCase>(),
    ),
  );
  sl.registerFactoryParam<TicketDetailsCubit, String, void>(
    (ticketId, _) => TicketDetailsCubit(
      getSupportTicketDetailsUseCase: sl<GetSupportTicketDetailsUseCase>(),
      ticketId: ticketId,
    ),
  );
  sl.registerFactory<CreateTicketCubit>(
    () => CreateTicketCubit(
      createSupportTicketUseCase: sl<CreateSupportTicketUseCase>(),
    ),
  );
  sl.registerLazySingleton<GetChatHistoryUseCase>(
    () => GetChatHistoryUseCase(sl<ProfileRepository>()),
  );
  sl.registerLazySingleton<SendChatMessageUseCase>(
    () => SendChatMessageUseCase(sl<ProfileRepository>()),
  );
  sl.registerFactory<SupportChatCubit>(
    () => SupportChatCubit(
      getChatHistoryUseCase: sl<GetChatHistoryUseCase>(),
      sendChatMessageUseCase: sl<SendChatMessageUseCase>(),
      tokenStorage: sl<AuthTokenStorage>(),
    ),
  );

  // Training Applications Feature
  sl.registerLazySingleton<TrainingApplicationsApiService>(
    () => TrainingApplicationsApiService(sl<Dio>()),
  );
  sl.registerLazySingleton<TrainingApplicationsRemoteDataSource>(
    () => TrainingApplicationsRemoteDataSourceImpl(
      sl<TrainingApplicationsApiService>(),
    ),
  );
  sl.registerLazySingleton<TrainingApplicationsRepository>(
    () => TrainingApplicationsRepositoryImpl(
      sl<TrainingApplicationsRemoteDataSource>(),
    ),
  );
  sl.registerLazySingleton<UploadTrainingDocumentUseCase>(
    () => UploadTrainingDocumentUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<ValidateTrainingDurationUseCase>(
    () => ValidateTrainingDurationUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<GetAvailableProgramsUseCase>(
    () => GetAvailableProgramsUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<SubmitTrainingApplicationUseCase>(
    () =>
        SubmitTrainingApplicationUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<CalculatePaymentPriceUseCase>(
    () => CalculatePaymentPriceUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<InitializePaymentUseCase>(
    () => InitializePaymentUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<VerifyPaymentUseCase>(
    () => VerifyPaymentUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<GetTrainingDashboardUseCase>(
    () => GetTrainingDashboardUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<GetTrainingAcceptanceDetailsUseCase>(
    () => GetTrainingAcceptanceDetailsUseCase(
      sl<TrainingApplicationsRepository>(),
    ),
  );
  sl.registerLazySingleton<CancelTrainingAcceptanceUseCase>(
    () => CancelTrainingAcceptanceUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<GetDigitalCardUseCase>(
    () => GetDigitalCardUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<UploadDigitalCardPhotoUseCase>(
    () => UploadDigitalCardPhotoUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerLazySingleton<VerifyDigitalCardUseCase>(
    () => VerifyDigitalCardUseCase(sl<TrainingApplicationsRepository>()),
  );
  sl.registerFactory<VirtualCardCubit>(
    () => VirtualCardCubit(
      getDigitalCardUseCase: sl<GetDigitalCardUseCase>(),
      uploadPhotoUseCase: sl<UploadDigitalCardPhotoUseCase>(),
    ),
  );

  // Tasks Feature
  sl.registerLazySingleton<TasksApiService>(() => TasksApiService(sl<Dio>()));
  sl.registerLazySingleton<TasksRemoteDataSource>(
    () => TasksRemoteDataSourceImpl(sl<TasksApiService>()),
  );
  sl.registerLazySingleton<TasksRepository>(
    () => TasksRepositoryImpl(sl<TasksRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetTasksHistoryDaysUseCase>(
    () => GetTasksHistoryDaysUseCase(sl<TasksRepository>()),
  );
  sl.registerFactoryParam<DailyTasksListCubit, String?, void>(
    (initialProgramName, _) => DailyTasksListCubit(
      getHistoryDaysUseCase: sl<GetTasksHistoryDaysUseCase>(),
      getDashboardUseCase: sl<GetTrainingDashboardUseCase>(),
      getAcceptanceDetailsUseCase: sl<GetTrainingAcceptanceDetailsUseCase>(),
      initialProgramName: initialProgramName,
    ),
  );
  sl.registerLazySingleton<GetDayTimelineUseCase>(
    () => GetDayTimelineUseCase(sl<TasksRepository>()),
  );
  sl.registerLazySingleton<GetTaskDetailsUseCase>(
    () => GetTaskDetailsUseCase(sl<TasksRepository>()),
  );
  sl.registerLazySingleton<SubmitTaskUseCase>(
    () => SubmitTaskUseCase(sl<TasksRepository>()),
  );
  sl.registerFactoryParam<DayTimelineCubit, Map<String, String>, void>(
    (params, _) => DayTimelineCubit(
      getTimelineUseCase: sl<GetDayTimelineUseCase>(),
      programId: params['programId'] ?? '',
      targetDate: params['targetDate'] ?? '',
    ),
  );
  sl.registerFactoryParam<TaskDetailsCubit, String, void>(
    (taskId, _) => TaskDetailsCubit(
      getTaskDetailsUseCase: sl<GetTaskDetailsUseCase>(),
      submitTaskUseCase: sl<SubmitTaskUseCase>(),
      taskId: taskId,
    ),
  );
  sl.registerLazySingleton<GetProgramsProgressUseCase>(
    () => GetProgramsProgressUseCase(sl<TasksRepository>()),
  );
  sl.registerFactory<TasksCubit>(
    () => TasksCubit(
      getProgramsProgressUseCase: sl<GetProgramsProgressUseCase>(),
    ),
  );

  // Home Feature
  sl.registerLazySingleton<HomeApiService>(() => HomeApiService(sl<Dio>()));
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl<HomeApiService>()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetHomeSummaryUseCase>(
    () => GetHomeSummaryUseCase(sl<HomeRepository>()),
  );
  sl.registerFactory<HomeCubit>(
    () => HomeCubit(getHomeSummaryUseCase: sl<GetHomeSummaryUseCase>()),
  );

  // Alerts Feature
  sl.registerLazySingleton<AlertsApiService>(() => AlertsApiService(sl<Dio>()));
  sl.registerLazySingleton<AlertsRemoteDataSource>(
    () => AlertsRemoteDataSourceImpl(sl<AlertsApiService>()),
  );
  sl.registerLazySingleton<AlertsRepository>(
    () => AlertsRepositoryImpl(sl<AlertsRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetNotificationsUseCase>(
    () => GetNotificationsUseCase(sl<AlertsRepository>()),
  );
  sl.registerLazySingleton<MarkNotificationAsReadUseCase>(
    () => MarkNotificationAsReadUseCase(sl<AlertsRepository>()),
  );
  sl.registerLazySingleton<MarkAllNotificationsAsReadUseCase>(
    () => MarkAllNotificationsAsReadUseCase(sl<AlertsRepository>()),
  );
  sl.registerLazySingleton<NotificationsRealtimeService>(
    () => NotificationsRealtimeServiceImpl(sl<AuthTokenStorage>()),
  );
  sl.registerLazySingleton<AlertsCubit>(
    () => AlertsCubit(
      getNotificationsUseCase: sl<GetNotificationsUseCase>(),
      markNotificationAsReadUseCase: sl<MarkNotificationAsReadUseCase>(),
      markAllNotificationsAsReadUseCase:
          sl<MarkAllNotificationsAsReadUseCase>(),
      realtimeService: sl<NotificationsRealtimeService>(),
      tokenStorage: sl<AuthTokenStorage>(),
    ),
  );
}
