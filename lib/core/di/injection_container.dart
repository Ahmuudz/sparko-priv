import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../network/api_client.dart';

final GetIt sl = GetIt.instance;

/// Registers app-wide dependencies.
Future<void> configureDependencies() async {
  // Core
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<Dio>()));

  // Feature registrations should be added here.
}
