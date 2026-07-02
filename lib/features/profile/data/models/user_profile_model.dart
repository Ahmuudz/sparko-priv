import 'package:sparko/features/profile/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    super.fullName,
    super.nationalId,
    super.phoneNumber,
    super.email,
    super.country,
    super.city,
    super.classification,
    super.affiliationEntity,
    super.studySpecialization,
    super.interestedMajor,
    super.languageCode,
    super.isNotificationEnabled,
    super.isIdentityHidden,
    super.allowPhotosInFinalReport,
    super.avatarUrl,
    super.spkId,
    super.isFirstTimeLogin,
    super.status,
    super.isRegistrationComplete,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      fullName: _nullableString(json, 'fullName') ??
          _nullableString(json, 'name') ??
          _nullableString(json, 'userName') ??
          '',
      nationalId: _string(json, 'nationalId'),
      phoneNumber: _string(json, 'phoneNumber'),
      email: _string(json, 'email'),
      country: _string(json, 'country'),
      city: _string(json, 'city'),
      classification: _string(json, 'classification'),
      affiliationEntity: _string(json, 'affiliationEntity'),
      studySpecialization: _string(json, 'studySpecialization'),
      interestedMajor: _string(json, 'interestedMajor'),
      languageCode: _string(json, 'languageCode', fallback: 'ar'),
      isNotificationEnabled: _bool(
        json,
        'isNotificationEnabled',
        fallback: true,
      ),
      isIdentityHidden: _bool(json, 'isIdentityHidden'),
      allowPhotosInFinalReport: _bool(
        json,
        'allowPhotosInFinalReport',
        fallback: true,
      ),
      avatarUrl:
          _nullableString(json, 'avatarUrl') ??
          _nullableString(json, 'profileImageUrl') ??
          _nullableString(json, 'profilePictureUrl') ??
          _nullableString(json, 'imageUrl') ??
          _nullableString(json, 'image') ??
          _nullableString(json, 'avatar'),
      spkId:
          _nullableString(json, 'spkId') ?? _nullableString(json, 'sparkoId'),
      isFirstTimeLogin: _bool(json, 'isFirstTimeLogin'),
      status: _nullableString(json, 'status') ??
          _nullableString(json, 'userStatus') ??
          _nullableString(json, 'approvalStatus'),
      isRegistrationComplete: _bool(
        json,
        'isRegistrationComplete',
        fallback: _bool(
          json,
          'registrationComplete',
          fallback: _bool(json, 'isCompleted', fallback: true),
        ),
      ),
    );
  }

  static String _string(
    Map<String, dynamic> json,
    String key, {
    String fallback = '',
  }) {
    return _nullableString(json, key) ?? fallback;
  }

  static String? _nullableString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) {
      return null;
    }
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  static bool _bool(
    Map<String, dynamic> json,
    String key, {
    bool fallback = false,
  }) {
    final value = json[key];
    if (value is bool) {
      return value;
    }
    if (value is String) {
      return value.toLowerCase() == 'true';
    }
    return fallback;
  }
}
