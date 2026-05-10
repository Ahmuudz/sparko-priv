class AppStrings {
  AppStrings._();

  static const String logoAsset = 'assets/images/Group.svg';

  static const String back = 'رجوع';
  static const String basicDataTitle = 'مرحباً بك في سباركو';
  static const String basicDataSubtitle = 'أنشئ حسابك للبدء في رحلتك المهنية';
  static const String selectCountryTitle = 'اختر الدولة';
  static const String countrySearchHint = 'ابحث عن دولة...';

  static const String fullNameLabel = 'الاسم الكامل';
  static const String fullNameHint = 'ماجد بقشان';
  static const String nationalIdLabel = 'رقم الهوية الوطنية / الإقامة';
  static const String nationalIdHint = '1099999777';
  static const String mobileNumberLabel = 'رقم الجوال';
  static const String mobileNumberHint = '509891008';
  static const String emailLabel = 'البريد الإلكتروني';
  static const String emailHint = 'majed.try@sparko.com';
  static const String passwordLabel = 'كلمة المرور';
  static const String passwordHint = '********';
  static const String confirmPasswordLabel = 'تأكيد كلمة المرور';
  static const String confirmPasswordHint = '********';

  static const String agreementPrefix = 'للموافقة على ';
  static const String termsAndConditions = 'الشروط والأحكام.';
  static const String next = 'التالي';
  static const String loading = 'جاري المعالجة...';
  static const String createAccountLoading = 'جاري إنشاء الحساب...';
  static const String login = 'تسجيل الدخول';
  static const String loginIdentifierHint = 'email@sparko.app';
  static const String loginPasswordHint = '********';
  static const String verifyOtp = 'تأكيد الرمز';
  static const String otpCodeHint = '123456';
  static const String otpSuccessMessage = 'تم التحقق من الرمز بنجاح';
  static const String otpNationalIdMissingResend =
      'تعذر إعادة الإرسال: رقم الهوية غير متوفر.';
  static const String otpNationalIdMissingVerify =
      'تعذر التحقق: رقم الهوية غير متوفر.';
  static const String loginSuccessMessage = 'تم تسجيل الدخول بنجاح';
  static const String termsRequiredMessage =
      'يرجى الموافقة على الشروط والأحكام للمتابعة';

  /// رسائل التحقق من الحقول — استخدمها مع [AppValidator].
  static const String validationEmailRequired = 'البريد الإلكتروني مطلوب';
  static const String validationEmailInvalidFormat =
      'صيغة البريد الإلكتروني غير صحيحة';
  static const String validationPasswordRequired = 'كلمة المرور مطلوبة';
  static const String validationPasswordMinLength =
      'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
  static const String validationPasswordStrength =
      'يجب أن تحتوي كلمة المرور على حرف كبير وحرف صغير ورقم ورمز خاص مثل @ أو !';
  static const String validationConfirmPasswordRequired =
      'تأكيد كلمة المرور مطلوب';
  static const String validationPasswordsMismatch =
      'كلمتا المرور غير متطابقتين';
  static const String validationPhoneRequired = 'رقم الجوال مطلوب';
  static const String validationPhoneInvalidFormat =
      'صيغة رقم الجوال غير صحيحة';
  static const String validationUsernameRequired = 'اسم المستخدم مطلوب';
  static const String validationUsernameMinLength =
      'اسم المستخدم يجب أن يكون 3 أحرف على الأقل';
  static const String validationUsernameMaxLength =
      'اسم المستخدم يجب ألا يزيد عن 20 حرفًا';
  static const String validationUsernameInvalidChars =
      'اسم المستخدم يجب أن يحتوي على أحرف إنجليزية وأرقام وشرطة سفلية فقط';
  static const String validationFullNameRequired = 'الاسم الكامل مطلوب';
  static const String validationFullNameMinLength =
      'الاسم يجب أن يكون 3 أحرف على الأقل';
  static const String validationFullNameMaxLength =
      'الاسم يجب ألا يزيد عن 100 حرف';
  static const String validationFullNameInvalidChars =
      'الاسم يجب أن يحتوي على أحرف عربية أو إنجليزية فقط';
  static const String validationUrlRequired = 'الرابط مطلوب';
  static const String validationUrlInvalidFormat = 'صيغة الرابط غير صحيحة';
  static const String validationFieldRequired = 'هذا الحقل مطلوب';
  static String validationFieldMinLength(int minLength) =>
      'يجب إدخال $minLength أحرف على الأقل';
  static const String validationNumberRequired = 'الرقم مطلوب';
  static const String validationNumberInvalid = 'الرقم غير صحيح';
  static const String validationDateRequired = 'التاريخ مطلوب';
  static const String validationDateInvalidFormat =
      'صيغة التاريخ غير صحيحة — استخدم يومًا وشهرًا وسنة (مثال: ٠١/٠١/٢٠٢٤)';
  static const String validationArabicTextRequired = 'هذا الحقل مطلوب';
  static const String validationArabicTextOnly =
      'يجب أن يحتوي الحقل على حروف عربية فقط';
  static const String validationSaudiIdRequired =
      'رقم الهوية الوطنية أو الإقامة مطلوب';
  static const String validationSaudiIdTenDigits =
      'يجب أن يكون الرقم ١٠ أرقام بالضبط';
  static const String validationSaudiIdInvalid =
      'رقم الهوية أو الإقامة غير صحيح';

  static const String nameRequired = 'يرجى إدخال الاسم';
  static const String nationalIdRequired = 'يرجى إدخال رقم الهوية';
  static const String nationalIdLengthInvalid = 'يجب أن يكون 10 أرقام';
  static const String mobileNumberRequired = 'مطلوب';
  static const String mobileNumberLengthInvalid = 'قصير جداً';
  static const String emailRequired = 'يرجى إدخال البريد';
  static const String emailInvalid = 'بريد غير صحيح';
  static const String passwordLengthInvalid = 'يجب أن تكون 8 خانات على الأقل';
  static const String confirmPasswordMismatch = 'كلمتا المرور غير متطابقتين';
  static const String genericError = 'حدث خطأ غير متوقع، حاول مرة أخرى';

  /// رسائل أخطاء الشبكة والخادم (تُعرض في الـ SnackBar)
  static const String errorNetworkTimeout = 'انتهت مهلة الاتصال، حاول مرة أخرى';
  static const String errorNetworkUnavailable =
      'تعذر الاتصال بالخادم، تحقق من الإنترنت';
  static const String errorNetworkGeneric =
      'حدث خطأ في الشبكة، حاول مرة أخرى';
  static const String errorServerGeneric =
      'تعذر إكمال الطلب، حاول لاحقًا';
  static String errorHttpFailure(int? statusCode) {
    if (statusCode == null) {
      return errorServerGeneric;
    }
    return 'تعذر إكمال الطلب (رمز الخطأ: $statusCode)';
  }

  static const String errorInvalidLogin =
      'بيانات تسجيل الدخول غير صحيحة';
  static const String errorEmailAlreadyUsed =
      'البريد الإلكتروني مسجل مسبقًا';
  static const String errorInvalidOtp = 'رمز التحقق غير صحيح';
  static const String errorMockUnknownEndpoint =
      'مسار غير معروف (وضع تجريبي)';

  /// خطوات التسجيل (٢ و ٣)
  static const String validationRegistrationClassificationRequired =
      'يرجى اختيار تصنيفك للمتابعة';
  static const String validationRegistrationMajorRequired =
      'يرجى اختيار التخصص الدراسي';
  static const String validationRegistrationTrainingFocusRequired =
      'يرجى اختيار مجال التدريب (أحد الخيارين)';

  static const String registrationSuccessTitle = 'نجاح';
  static const String registrationSuccessMessage =
      'تم التحقق من كل البيانات بنجاح!';

  static const String countrySaudiArabia = 'المملكة العربية السعودية';
  static const String countryEgypt = 'مصر';
  static const String countryUnitedArabEmirates = 'الإمارات العربية المتحدة';
  static const String countryKuwait = 'الكويت';
  static const String countryQatar = 'قطر';
  static const String countryOman = 'عمان';
  static const String countryBahrain = 'البحرين';
  static const String countryJordan = 'الأردن';
  static const String countryLebanon = 'لبنان';
  static const String countryMorocco = 'المغرب';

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
}
