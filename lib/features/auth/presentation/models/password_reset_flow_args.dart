enum AuthOtpFlow { registration, passwordReset }

class AuthOtpScreenArgs {
  const AuthOtpScreenArgs({required this.identifier, required this.flow});

  final String identifier;
  final AuthOtpFlow flow;
}

class ResetPasswordScreenArgs {
  const ResetPasswordScreenArgs({required this.identifier, required this.otp});

  final String identifier;
  final String otp;
}
