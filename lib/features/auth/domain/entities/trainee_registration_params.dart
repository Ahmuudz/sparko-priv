import 'package:equatable/equatable.dart';

/// Request payload for `POST /api/auth/trainee-registration` (trainee account creation).
///
/// Backend enums: `classification` 1–5, `gender` 0 = male, 1 = female.
class TraineeRegistrationParams extends Equatable {
  const TraineeRegistrationParams({
    required this.fullName,
    required this.nationalId,
    required this.countryCode,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.country,
    required this.city,
    required this.classification,
    required this.affiliationEntity,
    required this.studySpecialization,
    required this.interestedMajor,
    required this.acceptTermsAndConditions,
    required this.gender,
  });

  final String fullName;
  final String nationalId;
  final String countryCode;
  final String phoneNumber;
  final String email;
  final String password;
  final String confirmPassword;
  final String country;
  final String city;

  /// Trainee classification per API: 1 university … 5 employee.
  final int classification;
  final String affiliationEntity;
  final String studySpecialization;
  final String interestedMajor;
  final bool acceptTermsAndConditions;

  /// 0 male, 1 female.
  final int gender;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'fullName': fullName,
      'nationalId': nationalId,
      'countryCode': countryCode,
      'phoneNumber': phoneNumber,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'country': country,
      'city': city,
      'classification': classification,
      'affiliationEntity': affiliationEntity,
      'studySpecialization': studySpecialization,
      'interestedMajor': interestedMajor,
      'acceptTermsAndConditions': acceptTermsAndConditions,
      'gender': gender,
    };
  }

  @override
  List<Object?> get props => <Object?>[
    fullName,
    nationalId,
    countryCode,
    phoneNumber,
    email,
    password,
    confirmPassword,
    country,
    city,
    classification,
    affiliationEntity,
    studySpecialization,
    interestedMajor,
    acceptTermsAndConditions,
    gender,
  ];
}
