import 'package:flutter/material.dart';
import 'package:sparko/features/onboarding/presentation/widgets/onboarding_last_page.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen.dart';
import '../../features/onboarding/presentation/pages/splash_screen.dart';

/// Centralized route names and route generation.
class AppRoutes {
  AppRoutes._();

  static const String initial = splash;
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String onboardingLast = '/onboarding-last';
  static const String login = '/login';
  static const String register = '/register';
  static const String otp = '/otp';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute<void>(
          builder: (_) => const OnboardingScreen(),
        );
      case onboardingLast:
        return MaterialPageRoute<void>(
          builder: (context) => OnboardingLastPage(
            onBack: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
            },
            onSkip: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.login);
            },
             onStartNow: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.login);
            },
             onLogin: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.login);

            },
           
          ),
        );
      case login:
        return MaterialPageRoute<void>(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute<void>(builder: (_) => const RegisterScreen());
      case otp:
        return MaterialPageRoute<void>(builder: (_) => const OtpScreen());
      default:
        return MaterialPageRoute<void>(builder: (_) => const LoginScreen());
    }
  }
}
