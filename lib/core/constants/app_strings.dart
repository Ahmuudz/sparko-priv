import 'package:sparko/generated/l10n.dart';

class AppStrings {
  AppStrings._();

  static const String logoAsset = 'assets/images/Group.svg';

  static String get back => S.current.back;
  static String get basicDataTitle => S.current.basicDataTitle;
  static String get basicDataSubtitle => S.current.basicDataSubtitle;
  static String get selectCountryTitle => S.current.selectCountryTitle;
  static String get countrySearchHint => S.current.countrySearchHint;

  static String get fullNameLabel => S.current.fullNameLabel;
  static String get fullNameHint => S.current.fullNameHint;
  static String get nationalIdLabel => S.current.nationalIdLabel;
  static String get nationalIdHint => S.current.nationalIdHint;
  static String get mobileNumberLabel => S.current.mobileNumberLabel;
  static String get mobileNumberHint => S.current.mobileNumberHint;
  static String get emailLabel => S.current.emailLabel;
  static String get emailHint => S.current.emailHint;
  static String get passwordLabel => S.current.passwordLabel;
  static String get passwordHint => S.current.passwordHint;
  static String get confirmPasswordLabel => S.current.confirmPasswordLabel;
  static String get confirmPasswordHint => S.current.confirmPasswordHint;

  static String get agreementPrefix => S.current.agreementPrefix;
  static String get termsAndConditions => S.current.termsAndConditions;
  static String get next => S.current.next;
  static String get loading => S.current.loading;
  static String get createAccountLoading => S.current.createAccountLoading;
  static String get login => S.current.login;
  static String get verifyOtp => S.current.verifyOtp;
  static String get otpSuccessMessage => S.current.otpSuccessMessage;
  static String get otpNationalIdMissingResend =>
      S.current.otpNationalIdMissingResend;
  static String get otpNationalIdMissingVerify =>
      S.current.otpNationalIdMissingVerify;
  static String get loginSuccessMessage => S.current.loginSuccessMessage;
  static String get termsRequiredMessage => S.current.termsRequiredMessage;

  /// Validation messages - delegating dynamically to S.current
  static String get validationEmailRequired =>
      S.current.validationEmailRequired;
  static String get validationEmailInvalidFormat =>
      S.current.validationEmailInvalidFormat;
  static String get validationPasswordRequired =>
      S.current.validationPasswordRequired;
  static String get validationPasswordMinLength =>
      S.current.validationPasswordMinLength;
  static String get validationPasswordStrength =>
      S.current.validationPasswordStrength;
  static String get validationConfirmPasswordRequired =>
      S.current.validationConfirmPasswordRequired;
  static String get validationPasswordsMismatch =>
      S.current.validationPasswordsMismatch;
  static String get validationPhoneRequired =>
      S.current.validationPhoneRequired;
  static String get validationPhoneInvalidFormat =>
      S.current.validationPhoneInvalidFormat;
  static String get validationUsernameRequired =>
      S.current.validationUsernameRequired;
  static String get validationUsernameMinLength =>
      S.current.validationUsernameMinLength;
  static String get validationUsernameMaxLength =>
      S.current.validationUsernameMaxLength;
  static String get validationUsernameInvalidChars =>
      S.current.validationUsernameInvalidChars;
  static String get validationFullNameRequired =>
      S.current.validationFullNameRequired;
  static String get validationFullNameMinLength =>
      S.current.validationFullNameMinLength;
  static String get validationFullNameMaxLength =>
      S.current.validationFullNameMaxLength;
  static String get validationFullNameInvalidChars =>
      S.current.validationFullNameInvalidChars;
  static String get validationUrlRequired => S.current.validationUrlRequired;
  static String get validationUrlInvalidFormat =>
      S.current.validationUrlInvalidFormat;
  static String get validationFieldRequired =>
      S.current.validationFieldRequired;

  static String validationFieldMinLength(int minLength) =>
      'يجب إدخال $minLength أحرف على الأقل';

  static String get validationNumberRequired =>
      S.current.validationNumberRequired;
  static String get validationNumberInvalid =>
      S.current.validationNumberInvalid;
  static String get validationDateRequired => S.current.validationDateRequired;
  static String get validationDateInvalidFormat =>
      S.current.validationDateInvalidFormat;
  static String get validationArabicTextRequired =>
      S.current.validationArabicTextRequired;
  static String get validationArabicTextOnly =>
      S.current.validationArabicTextOnly;
  static String get validationSaudiIdRequired =>
      S.current.validationSaudiIdRequired;
  static String get validationSaudiIdTenDigits =>
      S.current.validationSaudiIdTenDigits;
  static String get validationSaudiIdInvalid =>
      S.current.validationSaudiIdInvalid;

  static String get nameRequired => S.current.nameRequired;
  static String get nationalIdRequired => S.current.nationalIdRequired;
  static String get nationalIdLengthInvalid =>
      S.current.nationalIdLengthInvalid;
  static String get mobileNumberRequired => S.current.mobileNumberRequired;
  static String get mobileNumberLengthInvalid =>
      S.current.mobileNumberLengthInvalid;
  static String get emailRequired => S.current.emailRequired;
  static String get emailInvalid => S.current.emailInvalid;
  static String get passwordLengthInvalid => S.current.passwordLengthInvalid;
  static String get confirmPasswordMismatch =>
      S.current.confirmPasswordMismatch;
  static String get genericError => S.current.genericError;

  /// Network error messages
  static String get errorNetworkTimeout => S.current.errorNetworkTimeout;
  static String get errorNetworkUnavailable =>
      S.current.errorNetworkUnavailable;
  static String get errorNetworkGeneric => S.current.errorNetworkGeneric;
  static String get errorServerGeneric => S.current.errorServerGeneric;

  static String errorHttpFailure(int? statusCode) {
    if (statusCode == null) {
      return errorServerGeneric;
    }
    return 'تعذر إكمال الطلب (رمز الخطأ: $statusCode)';
  }

  static String get errorInvalidLogin => S.current.errorInvalidLogin;
  static String get errorEmailAlreadyUsed => S.current.errorEmailAlreadyUsed;
  static String get errorInvalidOtp => S.current.errorInvalidOtp;
  static String get errorMockUnknownEndpoint =>
      S.current.errorMockUnknownEndpoint;

  /// Registration fields
  static String get validationRegistrationClassificationRequired =>
      S.current.validationRegistrationClassificationRequired;
  static String get validationRegistrationMajorRequired =>
      S.current.validationRegistrationMajorRequired;
  static String get validationRegistrationTrainingFocusRequired =>
      S.current.validationRegistrationTrainingFocusRequired;

  static String get registrationSuccessTitle =>
      S.current.registrationSuccessTitle;
  static String get registrationSuccessMessage =>
      S.current.registrationSuccessMessage;

  /// Country names
  static String get countrySaudiArabia => S.current.countrySaudiArabia;
  static String get countryEgypt => S.current.countryEgypt;
  static String get countryUnitedArabEmirates =>
      S.current.countryUnitedArabEmirates;
  static String get countryKuwait => S.current.countryKuwait;
  static String get countryQatar => S.current.countryQatar;
  static String get countryOman => S.current.countryOman;
  static String get countryBahrain => S.current.countryBahrain;
  static String get countryJordan => S.current.countryJordan;
  static String get countryLebanon => S.current.countryLebanon;
  static String get countryMorocco => S.current.countryMorocco;

  /// Flags (Static constants as they are not language-specific)
  static const String flagSaudiArabia = '🇸🇦';
  static const String flagEgypt = '🇪🇬';
  static const String flagUnitedArabEmirates = '🇦🇪';
  static const String flagKuwait = '🇰🇼';
  static const String flagQatar = '🇶🇦';
  static const String flagOman = '🇴🇲';
  static const String flagBahrain = '🇧🇭';
  static const String flagJordan = '🇯🇴';
  static const String flagLebanon = '🇱🇧';
  static const String flagMorocco = '🇲🇦';

  /// Country codes (Static constants as they are not language-specific)
  static const String codeSaudiArabia = '+966';
  static const String codeEgypt = '+20';
  static const String codeUnitedArabEmirates = '+971';
  static const String codeKuwait = '+965';
  static const String codeQatar = '+974';
  static const String codeOman = '+968';
  static const String codeBahrain = '+973';
  static const String codeJordan = '+962';
  static const String codeLebanon = '+961';
  static const String codeMorocco = '+212';

  // Select Training Flow
  static String get selectTrainingFlowTitle =>
      S.current.selectTrainingFlowTitle;
  static String get selectTrainingFlowSubtitle =>
      S.current.selectTrainingFlowSubtitle;

  static const String statsCountriesValue = '8';
  static String get statsCountriesLabel => S.current.statsCountriesLabel;
  static const String statsRegisteredValue = '12K+';
  static String get statsRegisteredLabel => S.current.statsRegisteredLabel;
  static const String statsHostsValue = '500+';
  static String get statsHostsLabel => S.current.statsHostsLabel;

  static String get whySparko => S.current.whySparko;

  static String get service1Title => S.current.service1Title;
  static String get service1Description => S.current.service1Description;
  static String get service2Title => S.current.service2Title;
  static String get service2Description => S.current.service2Description;
  static String get service3Title => S.current.service3Title;
  static String get service3Description => S.current.service3Description;
  static String get service4Title => S.current.service4Title;
  static String get service4Description => S.current.service4Description;

  static String get buttonSelectTraining => S.current.buttonSelectTraining;

  // Select training program screen
  static String get customAppBarStartChoosingTitle =>
      S.current.customAppBarStartChoosingTitle;
  static String get buttonContinue => S.current.buttonContinue;

  // Cooperative training details screen
  static String get cooperativeTrainingTitle =>
      S.current.cooperativeTrainingTitle;
  static String get cooperativeTrainingSpecializationLabel =>
      S.current.cooperativeTrainingSpecializationLabel;
  static String get cooperativeTrainingSpecializationHint =>
      S.current.cooperativeTrainingSpecializationHint;
  static String get cooperativeTrainingScopeLabel =>
      S.current.cooperativeTrainingScopeLabel;
  static String get cooperativeTrainingScopeHint =>
      S.current.cooperativeTrainingScopeHint;
  static String get cooperativeTrainingDurationLabel =>
      S.current.cooperativeTrainingDurationLabel;
  static const List<String> cooperativeTrainingDurationOptions = [
    'شهر واحد',
    '3 أشهر',
    '6 أشهر',
    'سنة',
  ];
  static String get cooperativeTrainingStartDateLabel =>
      S.current.cooperativeTrainingStartDateLabel;
  static String get cooperativeTrainingStartDateHint =>
      S.current.cooperativeTrainingStartDateHint;
  static String get cooperativeTrainingDocumentsLabel =>
      S.current.cooperativeTrainingDocumentsLabel;
  static String get cooperativeTrainingDocumentOne =>
      S.current.cooperativeTrainingDocumentOne;
  static String get cooperativeTrainingDocumentTwo =>
      S.current.cooperativeTrainingDocumentTwo;
  static String get cooperativeTrainingDocumentThree =>
      S.current.cooperativeTrainingDocumentThree;
  static String get buttonSaveAndContinue => S.current.buttonSaveAndContinue;

  static String get trainingOptionCooperativeTitle =>
      S.current.trainingOptionCooperativeTitle;
  static String get trainingOptionCooperativeDescription =>
      S.current.trainingOptionCooperativeDescription;
  static const List<String> trainingOptionCooperativeChips = [
    'طالب جامعي',
    'معتمد أكاديمياً',
  ];

  static String get trainingOptionInternshipTitle =>
      S.current.trainingOptionInternshipTitle;
  static String get trainingOptionInternshipDescription =>
      S.current.trainingOptionInternshipDescription;
  static const List<String> trainingOptionInternshipChips = [
    'طبي / صحي',
    'إلزامي للتخرج',
  ];

  static String get trainingOptionQualificationTitle =>
      S.current.trainingOptionQualificationTitle;
  static String get trainingOptionQualificationDescription =>
      S.current.trainingOptionQualificationDescription;
  static const List<String> trainingOptionQualificationChips = [
    'خريجون / باحث عن عمل',
    'تعزيز التوظيف',
  ];

  static String get trainingOptionVocationalTitle =>
      S.current.trainingOptionVocationalTitle;
  static String get trainingOptionVocationalDescription =>
      S.current.trainingOptionVocationalDescription;
  static const List<String> trainingOptionVocationalChips = [
    'موظفون',
    'تطوير مهني',
  ];
}
