import 'package:sparko/core/constants/app_strings.dart';

/// Form validators — جميع الرسائل بالعربية عبر [AppStrings].
class AppValidator {
  AppValidator._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// على الأقل 8 خانات، حرف كبير وصغير ورقم ورمز خاص.
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  static final RegExp _phoneRegex = RegExp(r'^(\+?966|0)?[1-9]\d{8}$');

  static final RegExp _usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  static final RegExp _urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  /// أسماء عربية أو إنجليزية مع المسافات والشرطة والفاصلة العليا.
  static final RegExp _fullNameRegex = RegExp(
    r"^[\u0600-\u06FF\u0750-\u077Fa-zA-Z\s\-'.]+$",
  );

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationEmailRequired;
    }

    if (!_emailRegex.hasMatch(value.trim())) {
      return AppStrings.validationEmailInvalidFormat;
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationPasswordRequired;
    }

    if (value.length < 8) {
      return AppStrings.validationPasswordMinLength;
    }

    if (!_passwordRegex.hasMatch(value)) {
      return AppStrings.validationPasswordStrength;
    }

    return null;
  }

  /// [password] كلمة المرور الأساسية، [confirmPassword] حقل التأكيد.
  static String? validatePasswordConfirmation(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return AppStrings.validationConfirmPasswordRequired;
    }

    if (password != confirmPassword) {
      return AppStrings.validationPasswordsMismatch;
    }

    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationPhoneRequired;
    }

    if (!_phoneRegex.hasMatch(value.replaceAll('-', '').replaceAll(' ', ''))) {
      return AppStrings.validationPhoneInvalidFormat;
    }

    return null;
  }

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationUsernameRequired;
    }

    if (value.length < 3) {
      return AppStrings.validationUsernameMinLength;
    }

    if (value.length > 20) {
      return AppStrings.validationUsernameMaxLength;
    }

    if (!_usernameRegex.hasMatch(value)) {
      return AppStrings.validationUsernameInvalidChars;
    }

    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationFullNameRequired;
    }

    if (value.length < 3) {
      return AppStrings.validationFullNameMinLength;
    }

    if (value.length > 100) {
      return AppStrings.validationFullNameMaxLength;
    }

    if (!_fullNameRegex.hasMatch(value.trim())) {
      return AppStrings.validationFullNameInvalidChars;
    }

    return null;
  }

  static String? validateURL(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationUrlRequired;
    }

    if (!_urlRegex.hasMatch(value)) {
      return AppStrings.validationUrlInvalidFormat;
    }

    return null;
  }

  static String? validateTextField(String? value, {int minLength = 1}) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationFieldRequired;
    }

    if (value.length < minLength) {
      return AppStrings.validationFieldMinLength(minLength);
    }

    return null;
  }

  static String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationNumberRequired;
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return AppStrings.validationNumberInvalid;
    }

    return null;
  }

  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationDateRequired;
    }

    if (!RegExp(
      r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[012])/\d{4}$',
    ).hasMatch(value)) {
      return AppStrings.validationDateInvalidFormat;
    }

    return null;
  }

  static String? validateArabicText(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationArabicTextRequired;
    }

    if (!RegExp(r'^[\u0600-\u06FF\s]+$').hasMatch(value)) {
      return AppStrings.validationArabicTextOnly;
    }

    return null;
  }

  static String? validateSaudiId(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.validationSaudiIdRequired;
    }

    final String normalized = value.trim();

    if (!RegExp(r'^\d{10}$').hasMatch(normalized)) {
      return AppStrings.validationSaudiIdTenDigits;
    }

    final String? idType = _getSaudiIdType(normalized);
    if (idType == null) {
      return AppStrings.validationSaudiIdInvalid;
    }

    int sum = 0;
    for (int i = 0; i < 9; i++) {
      int digit = int.parse(normalized[i]);

      if (i % 2 == 0) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
    }

    final int checkDigit = int.parse(normalized[9]);
    final int calculatedCheckDigit = (10 - (sum % 10)) % 10;

    if (calculatedCheckDigit != checkDigit) {
      return AppStrings.validationSaudiIdInvalid;
    }

    return null;
  }

  static String? _getSaudiIdType(String id) {
    if (id.startsWith('1')) {
      return 'هوية وطنية';
    }

    if (id.startsWith('2')) {
      return 'إقامة';
    }

    return null;
  }

  static bool isValidEmail(String email) => validateEmail(email) == null;

  static bool isValidPassword(String password) =>
      validatePassword(password) == null;

  static bool isValidPhoneNumber(String phone) =>
      validatePhoneNumber(phone) == null;

  static bool isValidUsername(String username) =>
      validateUsername(username) == null;

  static bool isValidURL(String url) => validateURL(url) == null;
}
