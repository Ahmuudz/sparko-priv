import 'package:flutter/material.dart';
import 'package:sparko/features/auth/presentation/models/password_reset_flow_args.dart';
import 'package:sparko/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:sparko/features/auth/presentation/screens/Registration_step_two_screen.dart';
import 'package:sparko/features/auth/presentation/screens/login_success_screen.dart';
import 'package:sparko/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:sparko/features/auth/presentation/screens/registration_step_three_screen.dart';
import 'package:sparko/features/auth/presentation/screens/registration_success_screen.dart';
import 'package:sparko/features/auth/presentation/screens/rejected_screen.dart';
import 'package:sparko/features/auth/presentation/screens/waiting_for_approve_screen.dart';
import 'package:sparko/features/onboarding/presentation/screens/entry_screen.dart';
import 'package:sparko/features/select_training_flow/presentation/screens/orders_tracking_screen.dart';
import 'package:sparko/features/select_training_flow/presentation/screens/training_details_screen.dart';
import 'package:sparko/features/select_training_flow/presentation/screens/payment_details_screen.dart';
import 'package:sparko/features/select_training_flow/presentation/screens/payment_succesfull_screen.dart';
import 'package:sparko/features/select_training_flow/presentation/screens/virtual_card_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/terms_and_conditions_page.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/select_training_flow/presentation/screens/intro_screen.dart';
import '../../features/select_training_flow/presentation/screens/select_your_training_program_screen.dart';
import '../../features/select_training_flow/presentation/screens/cooperative_training_screen.dart';
import '../../features/select_training_flow/presentation/screens/sort_preferences_screen.dart';
import '../../features/select_training_flow/presentation/screens/field_training_opportunities_screen.dart';
import 'package:sparko/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:sparko/features/alerts/presentation/pages/alerts_page.dart';
import 'package:sparko/features/tasks/presentation/pages/tasks_screen.dart';
import 'package:sparko/features/tasks/presentation/pages/task_details_screen.dart';
import 'package:sparko/features/tasks/presentation/pages/task_submission_screen.dart';
import 'package:sparko/features/tasks/presentation/pages/daily_tasks_list_screen.dart';
import 'package:sparko/features/tasks/presentation/pages/day_tasks_screen.dart';
import 'package:sparko/features/tasks/presentation/pages/day_evaluation_screen.dart';
import 'package:sparko/features/profile/presentation/pages/account_details_screen.dart';
import 'package:sparko/features/profile/presentation/pages/language_selection_screen.dart';
import 'package:sparko/features/profile/presentation/pages/support_screen.dart';
import 'package:sparko/features/profile/presentation/pages/privacy_and_security_screen.dart';
import 'package:sparko/features/profile/presentation/pages/support_chat_screen.dart';
import 'package:sparko/features/profile/presentation/pages/create_ticket_screen.dart';
import 'package:sparko/features/profile/presentation/pages/ticket_details_screen.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/presentation/models/training_program_selection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/daily_tasks_list_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/day_timeline_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/task_details_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/virtual_card_cubit.dart';

/// Centralized route names and route generation.
class AppRoutes {
  AppRoutes._();

  static const String initial = splash;
  static const String splash = '/splash';
  static const String intro = '/intro';
  static const String onboarding = '/onboarding';
  static const String selectTrainingProgram = '/select-training-program';
  static const String cooperativeTrainingRoute = '/cooperative-training';
  static const String sortPreferences = '/sort-preferences';
  static const String fieldTrainingOpportunities =
      '/field-training-opportunities';
  static const String entry = '/entry';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String resetPassword = '/reset-password';
  static const String otpresetpassword = '/otp-reset-password';
  static const String termsAndConditions = '/termsAndConditions';
  static const String registrationsteptwo = '/registrationsteptwo';
  static const String registrationstepthree = '/registrationstepthree';
  static const String registrationsuccess = '/registrationsuccess';
  static const String loginSuccess = '/loginsuccess';
  static const String ordersTracking = '/orders-tracking';
  static const String trainingdetails = '/training-details';
  static const String paymentDetails = '/payment-details';
  static const String paymentSuccesfull = '/payment-succesfull';
  static const String virtualCard = '/virtual-card';
  static const String dashboard = '/dashboard';
  static const String alerts = '/alerts';
  static const String taskDetails = '/task-details';
  static const String taskSubmission = '/task-submission';
  static const String dailyTasksList = '/daily-tasks-list';
  static const String dayTasks = '/day-tasks';
  static const String dayEvaluation = '/day-evaluation';
  static const String accountDetails = '/account-details';
  static const String languageSelection = '/language-selection';
  static const String support = '/support';
  static const String privacyAndSecurity = '/privacy-and-security';
  static const String supportChat = '/support-chat';
  static const String createTicket = '/create-ticket';
  static const String supportTicketDetails = '/support-ticket-details';
  static const String waitingForApproveScreen = '/waiting-for-approve';
  static const String rejectedScreen = '/rejected';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(builder: (_) => const SplashScreen());
      case intro:
        return MaterialPageRoute<void>(builder: (_) => const IntroScreen());
      case selectTrainingProgram:
        return MaterialPageRoute<void>(
          builder: (_) => const SelectYourTrainingProgramScreen(),
        );

      case cooperativeTrainingRoute:
        return MaterialPageRoute<void>(
          builder: (_) => CooperativeTrainingScreen(
            selection: settings.arguments as TrainingProgramSelection?,
          ),
        );
      case sortPreferences:
        final args = settings.arguments as SortPreferencesArgs;
        return MaterialPageRoute<void>(
          builder: (_) => SortPreferencesScreen(args: args),
        );
      case fieldTrainingOpportunities:
        final args = settings.arguments as TrainingOpportunitiesArgs;
        return MaterialPageRoute<void>(
          builder: (_) => FieldTrainingOpportunitiesScreen(args: args),
        );
      case onboarding:
        return MaterialPageRoute<void>(
          builder: (_) => const OnboardingScreen(),
        );
      case entry:
        return MaterialPageRoute<void>(builder: (_) => const EntryPage());
      case login:
        return MaterialPageRoute<void>(
          builder: (_) => LoginScreen(
            isNavigateWithEntryPage: (settings.arguments as bool?) ?? false,
          ),
        );
      case forgotPassword:
        return MaterialPageRoute<void>(
          builder: (_) => const ForgotPasswordScreen(),
        );
      case otp:
        return MaterialPageRoute<void>(
          builder: (_) =>
              OtpScreen(args: settings.arguments as AuthOtpScreenArgs),
        );
      case resetPassword:
        return MaterialPageRoute<void>(
          builder: (_) => ResetPasswordScreen(
            args: settings.arguments as ResetPasswordScreenArgs,
          ),
        );
      case termsAndConditions:
        return MaterialPageRoute<void>(
          builder: (_) => const TermsAndConditionsPage(),
        );
      case register:
        return MaterialPageRoute<void>(builder: (_) => const RegisterScreen());
      case registrationsteptwo:
        return MaterialPageRoute<void>(
          builder: (_) => const RegistrationStepTwoScreen(),
        );
      case registrationstepthree:
        return MaterialPageRoute<void>(
          builder: (_) => const RegistrationStepThreeScreen(),
        );
      case registrationsuccess:
        return MaterialPageRoute<void>(
          builder: (_) => const RegistrationSuccessScreen(),
        );
      case loginSuccess:
        return MaterialPageRoute<void>(
          builder: (_) => const LoginSuccessScreen(),
        );
      case dashboard:
        return MaterialPageRoute<void>(builder: (_) => const DashboardScreen());
      case alerts:
        return MaterialPageRoute<void>(builder: (_) => const AlertsPage());
      case taskDetails:
        final task = settings.arguments as TaskItem;
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<TaskDetailsCubit>(
            create: (_) => sl<TaskDetailsCubit>(param1: task.id)..load(),
            child: TaskDetailsScreen(task: task),
          ),
        );
      case taskSubmission:
        return MaterialPageRoute<void>(
          builder: (_) =>
              TaskSubmissionScreen(task: settings.arguments as TaskItem),
        );
      case dailyTasksList:
        final args = settings.arguments;
        String? initialProgramName;
        String? initialProgramId;
        if (args is Map<String, String>) {
          initialProgramId = args['programId'];
          initialProgramName = args['programName'];
        } else if (args is String?) {
          initialProgramName = args;
        }
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<DailyTasksListCubit>(
            create: (_) =>
                sl<DailyTasksListCubit>(param1: initialProgramName)
                  ..load(programId: initialProgramId),
            child: DailyTasksListScreen(programName: initialProgramName),
          ),
        );
      case dayTasks:
        final args = settings.arguments as Map<String, dynamic>;
        final programId = args['programId'] as String? ?? '';
        final rawDate = args['rawDate'] as String? ?? '';
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<DayTimelineCubit>(
            create: (_) => sl<DayTimelineCubit>(
              param1: <String, String>{
                'programId': programId,
                'targetDate': rawDate,
              },
            )..load(),
            child: DayTasksScreen(
              dayName: args['dayName'] as String,
              date: args['date'] as String,
            ),
          ),
        );
      case dayEvaluation:
        final args = settings.arguments as Map<String, dynamic>;
        final cubit = args['cubit'] as DayTimelineCubit?;
        if (cubit != null) {
          return MaterialPageRoute<void>(
            builder: (_) => BlocProvider<DayTimelineCubit>.value(
              value: cubit,
              child: DayEvaluationScreen(
                dayName: args['dayName'] as String,
                date: args['date'] as String,
              ),
            ),
          );
        }
        return MaterialPageRoute<void>(
          builder: (_) => DayEvaluationScreen(
            dayName: args['dayName'] as String,
            date: args['date'] as String,
            isEvaluated: args['isEvaluated'] as bool? ?? false,
          ),
        );
      case accountDetails:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<ProfileCubit>(
            create: (_) => sl<ProfileCubit>()..loadProfile(),
            child: const AccountDetailsScreen(),
          ),
        );
      case languageSelection:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<ProfileCubit>(
            create: (_) => sl<ProfileCubit>()..loadProfile(),
            child: const LanguageSelectionScreen(),
          ),
        );
      case support:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<SupportChatCubit>(
            create: (_) => sl<SupportChatCubit>(),
            child: const SupportScreen(),
          ),
        );
      case privacyAndSecurity:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<ProfileCubit>(
            create: (_) => sl<ProfileCubit>()..loadProfile(),
            child: const PrivacyAndSecurityScreen(),
          ),
        );
      case supportChat:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<SupportChatCubit>(
            create: (_) => sl<SupportChatCubit>(),
            child: const SupportChatScreen(),
          ),
        );
      case createTicket:
        return MaterialPageRoute<void>(
          builder: (_) => const CreateTicketScreen(),
        );
      case supportTicketDetails:
        final args = settings.arguments as TicketDetailsArgs;
        return MaterialPageRoute<void>(
          builder: (_) => TicketDetailsScreen(args: args),
        );
      case otpresetpassword:
        return MaterialPageRoute<void>(
          builder: (_) => const ForgotPasswordScreen(),
        );
      case ordersTracking:
        return MaterialPageRoute<void>(
          builder: (_) => const OrdersTrackingScreen(),
        );
      case trainingdetails:
        final args = settings.arguments as TrainingAcceptanceDetailsArgs;
        return MaterialPageRoute<void>(
          builder: (_) => TrainingDetailsScreen(args: args),
        );
      case paymentDetails:
        final args = settings.arguments as PaymentDetailsArgs;
        return MaterialPageRoute<void>(
          builder: (_) => PaymentDetailsScreen(args: args),
        );
      case paymentSuccesfull:
        return MaterialPageRoute<void>(
          builder: (_) => const PaymentSuccesfullScreen(),
        );
      case virtualCard:
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<VirtualCardCubit>(
            create: (_) => sl<VirtualCardCubit>()..loadCard(),
            child: const VirtualCardScreen(),
          ),
        );
      case waitingForApproveScreen:
        return MaterialPageRoute<void>(
          builder: (_) => const WaitingForApproveScreen(),
        );
      case rejectedScreen:
        return MaterialPageRoute<void>(builder: (_) => const RejectedScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
