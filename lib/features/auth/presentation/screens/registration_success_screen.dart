import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/widgets/success_view.dart';

class RegistrationSuccessScreen extends StatefulWidget {
  const RegistrationSuccessScreen({super.key});

  @override
  State<RegistrationSuccessScreen> createState() =>
      _RegistrationSuccessScreenState();
}

class _RegistrationSuccessScreenState extends State<RegistrationSuccessScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.login,
          (route) => false,
          arguments: false,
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
      title: "تم إنشاء حسابك، بنجاح",
      subtitle: "مرحباً بك يمكنك البدء مع منظومة Sparko",
    );
  }
}
