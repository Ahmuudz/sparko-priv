import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    this.fullName = '',
    this.nationalId = '',
    this.phoneNumber = '',
    this.email = '',
    this.country = '',
    this.city = '',
    this.classification = '',
    this.affiliationEntity = '',
    this.studySpecialization = '',
    this.interestedMajor = '',
    this.languageCode = 'ar',
    this.isNotificationEnabled = true,
    this.isIdentityHidden = false,
    this.allowPhotosInFinalReport = true,
    this.avatarUrl,
    this.spkId,
    this.isFirstTimeLogin = false,
    this.status,
    this.isRegistrationComplete = true,
  });

  final String fullName;
  final String nationalId;
  final String phoneNumber;
  final String email;
  final String country;
  final String city;
  final String classification;
  final String affiliationEntity;
  final String studySpecialization;
  final String interestedMajor;
  final String languageCode;
  final bool isNotificationEnabled;
  final bool isIdentityHidden;
  final bool allowPhotosInFinalReport;
  final String? avatarUrl;
  final String? spkId;
  final bool isFirstTimeLogin;
  final String? status;
  final bool isRegistrationComplete;

  String get displayName =>
      fullName.trim().isEmpty ? 'Sparko' : fullName.trim();

  String get initials {
    final parts = displayName
        .split(RegExp(r'\s+'))
        .where((part) => part.trim().isNotEmpty)
        .toList(growable: false);
    if (parts.isEmpty) {
      return 'S';
    }
    if (parts.length == 1) {
      return _firstCharacter(parts.first).toUpperCase();
    }
    return '${_firstCharacter(parts.first)}${_firstCharacter(parts.last)}'
        .toUpperCase();
  }

  String _firstCharacter(String value) {
    final runes = value.runes;
    if (runes.isEmpty) {
      return '';
    }
    return String.fromCharCode(runes.first);
  }

  UserProfile copyWith({
    String? fullName,
    String? nationalId,
    String? phoneNumber,
    String? email,
    String? country,
    String? city,
    String? classification,
    String? affiliationEntity,
    String? studySpecialization,
    String? interestedMajor,
    String? languageCode,
    bool? isNotificationEnabled,
    bool? isIdentityHidden,
    bool? allowPhotosInFinalReport,
    String? avatarUrl,
    String? spkId,
    bool? isFirstTimeLogin,
    String? status,
    bool? isRegistrationComplete,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      nationalId: nationalId ?? this.nationalId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      country: country ?? this.country,
      city: city ?? this.city,
      classification: classification ?? this.classification,
      affiliationEntity: affiliationEntity ?? this.affiliationEntity,
      studySpecialization: studySpecialization ?? this.studySpecialization,
      interestedMajor: interestedMajor ?? this.interestedMajor,
      languageCode: languageCode ?? this.languageCode,
      isNotificationEnabled:
          isNotificationEnabled ?? this.isNotificationEnabled,
      isIdentityHidden: isIdentityHidden ?? this.isIdentityHidden,
      allowPhotosInFinalReport:
          allowPhotosInFinalReport ?? this.allowPhotosInFinalReport,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      spkId: spkId ?? this.spkId,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      status: status ?? this.status,
      isRegistrationComplete: isRegistrationComplete ?? this.isRegistrationComplete,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    fullName,
    nationalId,
    phoneNumber,
    email,
    country,
    city,
    classification,
    affiliationEntity,
    studySpecialization,
    interestedMajor,
    languageCode,
    isNotificationEnabled,
    isIdentityHidden,
    allowPhotosInFinalReport,
    avatarUrl,
    spkId,
    isFirstTimeLogin,
    status,
    isRegistrationComplete,
  ];
}
