import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        unawaited(_goToOnboarding());
      }
    });

    _animationController.forward();
  }

  Future<void> _goToOnboarding() async {
    if (!mounted) {
      return;
    }

    final preferences = sl<SharedPreferences>();
    final tokenStorage = sl<AuthTokenStorage>();
    final hasSeenOnboarding =
        preferences.getBool(_hasSeenOnboardingKey) ?? false;
    final hasSession =
        tokenStorage.isLoggedIn &&
        (tokenStorage.accessToken?.isNotEmpty ?? false);

    if (!hasSeenOnboarding) {
      await Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
      return;
    }

    if (hasSession) {
      try {
        final profile = await sl<GetCurrentProfileUseCase>().call();
        if (!mounted) return;

        final status = profile.status?.toLowerCase();
        final isFirstTimeLogin = profile.isFirstTimeLogin;

        if (status == 'pending' ||
            status == 'waiting' ||
            status == 'waitingforapprove') {
          await Navigator.of(context)
              .pushReplacementNamed(AppRoutes.waitingForApproveScreen);
        } else if (status == 'rejected') {
          await Navigator.of(context)
              .pushReplacementNamed(AppRoutes.rejectedScreen);
        } else if (isFirstTimeLogin) {
          await Navigator.of(context).pushReplacementNamed(AppRoutes.intro);
        } else {
          await Navigator.of(context)
              .pushReplacementNamed(AppRoutes.dashboard);
        }
      } catch (e) {
        if (!mounted) return;

        if (!tokenStorage.isLoggedIn) {
          await Navigator.of(context).pushReplacementNamed(AppRoutes.login);
        } else {
          await Navigator.of(context)
              .pushReplacementNamed(AppRoutes.dashboard);
        }
      }
      return;
    }

    await Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: SvgIcon(
              asset: AppAssets.logo,
              width: 220.sp,
              height: 114.1.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
