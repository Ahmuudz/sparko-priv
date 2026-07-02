class LoginRequest {
  const LoginRequest({
    required this.identifier,
    required this.password,
    required this.acceptTermsAndConditions,
    this.loginType = 'User',
  });

  final String identifier;
  final String loginType;
  final String password;
  final bool acceptTermsAndConditions;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'identifier': identifier,
      'loginType': loginType,
      'password': password,
      'acceptTermsAndConditions': acceptTermsAndConditions,
    };
  }
}

class IdentifierRequest {
  const IdentifierRequest({required this.identifier});

  final String identifier;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'identifier': identifier};
  }
}

class OtpVerificationRequest {
  const OtpVerificationRequest({required this.identifier, required this.otp});

  final String identifier;
  final String otp;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'identifier': identifier, 'otp': otp};
  }
}

class RefreshTokenRequest {
  const RefreshTokenRequest({required this.token});

  final String token;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'token': token};
  }
}

class ResetPasswordRequest {
  const ResetPasswordRequest({
    required this.identifier,
    required this.newPassword,
    required this.otp,
  });

  final String identifier;
  final String newPassword;
  final String otp;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'identifier': identifier,
      'newPassword': newPassword,
      'otp': otp,
    };
  }
}
