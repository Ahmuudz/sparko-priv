/// Global constants shared across the app.
class AppConstants {
  AppConstants._();

  static const String appName = 'Sparko';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const bool useMockApi = true;

  // API configuration placeholders.
  static const String baseUrl = 'https://api.example.com';
}
