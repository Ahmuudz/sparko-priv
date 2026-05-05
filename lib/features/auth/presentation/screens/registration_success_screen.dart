import 'package:flutter/material.dart';
import 'package:sparko/core/constants/app_strings.dart';

class RegistrationSuccessScreen extends StatelessWidget {
  const RegistrationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.registrationSuccessTitle)),
      body: const Center(child: Text(AppStrings.registrationSuccessMessage)),
    );
  }
}
