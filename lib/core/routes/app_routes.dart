import 'package:flutter/material.dart';
import 'package:sparko/features/auth/presentation/screens/Registration_step_two_screen.dart';
import 'package:sparko/features/auth/presentation/screens/login_success_screen.dart';
import 'package:sparko/features/auth/presentation/screens/registration_step_three_screen.dart';
import 'package:sparko/features/auth/presentation/screens/registration_success_screen.dart';
import 'package:sparko/features/onboarding/presentation/screens/entry_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/terms_and_conditions_page.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';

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
  static const String registrationsteptwo = '/registrationsteptwo';
  static const String registrationstepthree = '/registrationstepthree';
  static const String registrationsuccess = '/registrationsuccess';
  static const String loginSuccess = '/loginsuccess';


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
        return MaterialPageRoute<void>(builder: (_) => LoginScreen(isNavigateWithEntryPage: settings.arguments as bool));
      case otp:
        return MaterialPageRoute<void>(builder: (_) => const OtpScreen());
      case termsAndConditions:
        return MaterialPageRoute<void>(
          builder: (_) => const TermsAndConditionsPage(),
        );
      case register:
        return MaterialPageRoute<void>(builder: (_) => const RegisterScreen());
        case registrationsteptwo:
        return MaterialPageRoute<void>(builder: (_) => const RegistrationStepTwoScreen());
      case registrationstepthree:
        return MaterialPageRoute<void>(builder: (_) => const RegistrationStepThreeScreen());
      case registrationsuccess:
        return MaterialPageRoute<void>(builder: (_) => const RegistrationSuccessScreen());
      case loginSuccess:
        return MaterialPageRoute<void>(builder: (_) => const LoginSuccessScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
