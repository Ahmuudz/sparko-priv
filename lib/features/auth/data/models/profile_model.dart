import 'package:sparko/core/error/exceptions.dart';
import '../../domain/entities/auth_profile.dart';

class ProfileModel extends AuthProfile {
  const ProfileModel({
    required super.isFirstTimeLogin,
    super.status,
    required super.isRegistrationComplete,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final isFirstTimeLogin = json['isFirstTimeLogin'] as bool? ?? false;
    final status = json['status'] as String? ??
        json['userStatus'] as String? ??
        json['approvalStatus'] as String?;

    final isRegistrationComplete = json['isRegistrationComplete'] as bool? ??
        json['registrationComplete'] as bool? ??
        json['isCompleted'] as bool? ??
        true;

    return ProfileModel(
      isFirstTimeLogin: isFirstTimeLogin,
      status: status,
      isRegistrationComplete: isRegistrationComplete,
    );
  }
}
