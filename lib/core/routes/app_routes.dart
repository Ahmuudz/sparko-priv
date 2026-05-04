import 'package:flutter/material.dart';
import 'package:sparko/features/auth/presentation/screens/basic_data_page.dart';
import 'package:sparko/features/onboarding/presentation/pages/entry_page.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/terms_and_conditions_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen.dart';
import '../../features/onboarding/presentation/pages/splash_screen.dart';

/// Centralized route names and route generation.
class AppRoutes {
  AppRoutes._();

  static const String initial = splash;
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String entry = '/entry';
  static const String login = '/login';
  static const String register = '/register';
  static const String otp = '/otp';
  static const String termsAndConditions = '/termsAndConditions';
  static const String basicData = '/basicData';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute<void>(
          builder: (_) => const OnboardingScreen(),
        );
      case entry:
        return MaterialPageRoute<void>(builder: (_) => const EntryPage());
      case login:
        return MaterialPageRoute<void>(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute<void>(builder: (_) => const RegisterScreen());
      case otp:
        return MaterialPageRoute<void>(builder: (_) => const OtpScreen());
      case termsAndConditions:
        return MaterialPageRoute<void>(
          builder: (_) => const TermsAndConditionsPage(),
        );
        case basicData:
        return MaterialPageRoute<void>(
          builder: (_) => const BasicDataPage(),
        );
      default:
        return MaterialPageRoute<void>(builder: (_) => const LoginScreen());
    }
  }
}
