/// Stores registration wizard data across steps before the final API submit.
class RegistrationFlowCache {
  String? nationalIdForOtp;

  String? fullName;
  String? nationalId;
  String? countryCode;
  String? phoneNumber;
  String? email;
  String? password;
  String? confirmPassword;
  bool acceptTermsAndConditions = false;

  String? country;
  String? city;
  String? classificationLabel;
  String? affiliationEntity;

  String? studySpecialization;
  String? interestedMajor;

  void saveStepOne({
    required String fullName,
    required String nationalId,
    required String countryCode,
    required String phoneNumber,
    required String email,
    required String password,
    required String confirmPassword,
    required bool acceptTermsAndConditions,
  }) {
    this.fullName = fullName;
    this.nationalId = nationalId;
    this.countryCode = countryCode;
    this.phoneNumber = phoneNumber;
    this.email = email;
    this.password = password;
    this.confirmPassword = confirmPassword;
    this.acceptTermsAndConditions = acceptTermsAndConditions;
  }

  void saveStepTwo({
    required String country,
    required String city,
    required String classificationLabel,
    required String affiliationEntity,
  }) {
    this.country = country;
    this.city = city;
    this.classificationLabel = classificationLabel;
    this.affiliationEntity = affiliationEntity;
  }

  void saveStepThree({
    required String studySpecialization,
    required String interestedMajor,
  }) {
    this.studySpecialization = studySpecialization;
    this.interestedMajor = interestedMajor;
  }

  void clear() {
    nationalIdForOtp = null;
    fullName = null;
    nationalId = null;
    countryCode = null;
    phoneNumber = null;
    email = null;
    password = null;
    confirmPassword = null;
    acceptTermsAndConditions = false;
    country = null;
    city = null;
    classificationLabel = null;
    affiliationEntity = null;
    studySpecialization = null;
    interestedMajor = null;
  }
}
