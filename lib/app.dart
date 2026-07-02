import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';
import 'generated/l10n.dart';

import 'core/di/injection_container.dart';
import 'core/localization/locale_cubit.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/constants.dart';

class SparkoApp extends StatefulWidget {
  const SparkoApp({super.key});

  @override
  State<SparkoApp> createState() => _SparkoAppState();
}

class _SparkoAppState extends State<SparkoApp> with WidgetsBindingObserver {
  late final AlertsCubit _alertsCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _alertsCubit = sl<AlertsCubit>();
    _alertsCubit.initializeForSession();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached) {
      _alertsCubit.shutdownSession();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(create: (context) => sl<LocaleCubit>()),
        BlocProvider<AlertsCubit>.value(value: _alertsCubit),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocBuilder<LocaleCubit, Locale>(
          builder: (context, localeState) {
            return MaterialApp(
              navigatorKey: sl<GlobalKey<NavigatorState>>(),
              debugShowCheckedModeBanner: false,
              title: AppConstants.appName,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.system,
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: S.delegate.supportedLocales,
              locale: localeState,
              initialRoute: AppRoutes.cooperativeTrainingRoute,
              onGenerateRoute: AppRoutes.onGenerateRoute,
            );
          },
        ),
      ),
    );
  }
}
