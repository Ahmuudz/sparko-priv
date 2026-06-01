import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/widgets/success_view.dart';

class LoginSuccessScreen extends StatefulWidget {
  const LoginSuccessScreen({super.key});

  @override
  State<LoginSuccessScreen> createState() =>
      _LoginSuccessScreenState();
}

class _LoginSuccessScreenState extends State<LoginSuccessScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 7), () {
      if (mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.dashboard,
          (route) => false,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SuccessView(
      title: "تم تسجيل الدخول، بنجاح",
      subtitle: "استمتع الان بتجربة فريدة وموثقة.",
    );
  }
}
