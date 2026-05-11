/// Global constants shared across the app.
class AppConstants {
  AppConstants._();

  static const String appName = 'Sparko';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const bool useMockApi = false;

  static const String baseUrl =
      'https://sparko-api-cgekcgafc0cycyfg.westeurope-01.azurewebsites.net';
}
