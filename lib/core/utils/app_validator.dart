/// App validator class for handling form validations with Arabic error messages
class AppValidator {
  /// Email regex pattern for validation
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Password regex pattern (at least 8 characters, uppercase, lowercase, number, special char)
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  /// Phone regex pattern (supports various formats)
  static final RegExp _phoneRegex = RegExp(r'^(\+?966|0)?[1-9]\d{8}$');

  /// Username regex pattern (alphanumeric and underscore, 3-20 characters)
  static final RegExp _usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  /// URL regex pattern
  static final RegExp _urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  /// Validate email address
  /// Returns error message if invalid, null if valid
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب'; // Email is required
    }

    if (!_emailRegex.hasMatch(value.trim())) {
      return 'صيغة البريد الإلكتروني غير صحيحة'; // Invalid email format
    }

    return null;
  }

  /// Validate password strength
  /// Returns error message if invalid, null if valid
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة'; // Password is required
    }

    if (value.length < 8) {
      return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل'; // Password must be at least 8 characters
    }

    if (!_passwordRegex.hasMatch(value)) {
      return 'كلمة المرور يجب أن تحتوي على أحرف كبيرة وصغيرة وأرقام ورموز خاصة'; // Password must contain uppercase, lowercase, numbers, and special characters
    }

    return null;
  }

  /// Validate password confirmation
  /// Returns error message if invalid, null if valid
  static String? validatePasswordConfirmation(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب'; // Password confirmation is required
    }

    if (password != confirmPassword) {
      return 'كلمات المرور غير متطابقة'; // Passwords do not match
    }

    return null;
  }

  /// Validate phone number
  /// Returns error message if invalid, null if valid
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب'; // Phone number is required
    }

    if (!_phoneRegex.hasMatch(value.replaceAll('-', '').replaceAll(' ', ''))) {
      return 'صيغة رقم الهاتف غير صحيحة'; // Invalid phone number format
    }

    return null;
  }

  /// Validate username
  /// Returns error message if invalid, null if valid
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'اسم المستخدم مطلوب'; // Username is required
    }

    if (value.length < 3) {
      return 'اسم المستخدم يجب أن يكون 3 أحرف على الأقل'; // Username must be at least 3 characters
    }

    if (value.length > 20) {
      return 'اسم المستخدم يجب ألا يزيد عن 20 حرف'; // Username must not exceed 20 characters
    }

    if (!_usernameRegex.hasMatch(value)) {
      return 'اسم المستخدم يجب أن يحتوي على أحرف وأرقام وشرطة سفلية فقط'; // Username can only contain letters, numbers, and underscores
    }

    return null;
  }

  /// Validate full name
  /// Returns error message if invalid, null if valid
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم الكامل مطلوب'; // Full name is required
    }

    if (value.length < 3) {
      return 'الاسم يجب أن يكون 3 أحرف على الأقل'; // Name must be at least 3 characters
    }

    if (value.length > 100) {
      return 'الاسم يجب ألا يزيد عن 100 حرف'; // Name must not exceed 100 characters
    }

    // Check if name contains only letters and spaces
    if (!RegExp(r'^[a-zA-Zأ-ي\s]+$').hasMatch(value)) {
      return 'الاسم يجب أن يحتوي على أحرف فقط'; // Name can only contain letters and spaces
    }

    return null;
  }

  /// Validate URL
  /// Returns error message if invalid, null if valid
  static String? validateURL(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرابط مطلوب'; // URL is required
    }

    if (!_urlRegex.hasMatch(value)) {
      return 'صيغة الرابط غير صحيحة'; // Invalid URL format
    }

    return null;
  }

  /// Validate text field (generic validation)
  /// Returns error message if invalid, null if valid
  static String? validateTextField(String? value, {int minLength = 1}) {
    if (value == null || value.isEmpty) {
      return 'هذا الحقل مطلوب'; // This field is required
    }

    if (value.length < minLength) {
      return 'يجب إدخال $minLength أحرف على الأقل'; // Must enter at least minLength characters
    }

    return null;
  }

  /// Validate number
  /// Returns error message if invalid, null if valid
  static String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرقم مطلوب'; // Number is required
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'الرقم غير صحيح'; // Invalid number
    }

    return null;
  }

  /// Validate date format (DD/MM/YYYY)
  /// Returns error message if invalid, null if valid
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'التاريخ مطلوب'; // Date is required
    }

    if (!RegExp(
      r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[012])/\d{4}$',
    ).hasMatch(value)) {
      return 'صيغة التاريخ غير صحيحة (DD/MM/YYYY)'; // Invalid date format
    }

    return null;
  }

  /// Validate Arabic text
  /// Returns error message if invalid, null if valid
  static String? validateArabicText(String? value) {
    if (value == null || value.isEmpty) {
      return 'هذا الحقل مطلوب'; // This field is required
    }

    if (!RegExp(r'^[أ-ي\s]+$').hasMatch(value)) {
      return 'هذا الحقل يجب أن يحتوي على نصوص عربية فقط'; // This field must contain Arabic text only
    }

    return null;
  }

  /// Validate Saudi National ID / Iqama
  /// Returns error message if invalid, null if valid
  static String? validateSaudiId(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهوية / الإقامة مطلوب';
    }

    final String normalized = value.trim();

    if (!RegExp(r'^\d{10}$').hasMatch(normalized)) {
      return 'رقم الهوية / الإقامة يجب أن\n يكون 10 أرقام';
    }

    final String? idType = _getSaudiIdType(normalized);
    if (idType == null) {
      return 'رقم الهوية / الإقامة غير صحيح';
    }

    int sum = 0;
    for (int i = 0; i < 9; i++) {
      int digit = int.parse(normalized[i]);

      // Multiply alternately by 2 for even indexes (1st, 3rd, ... digits)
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
      return 'رقم الهوية / الإقامة غير صحيح';
    }

    return null;
  }

  /// Returns Saudi ID type from first digit.
  /// 1 => هوية وطنية, 2 => إقامة, otherwise null.
  static String? _getSaudiIdType(String id) {
    if (id.startsWith('1')) {
      return 'هوية وطنية';
    }

    if (id.startsWith('2')) {
      return 'إقامة';
    }

    return null;
  }

  /// Check if email is valid
  static bool isValidEmail(String email) => validateEmail(email) == null;

  /// Check if password is valid
  static bool isValidPassword(String password) =>
      validatePassword(password) == null;

  /// Check if phone is valid
  static bool isValidPhoneNumber(String phone) =>
      validatePhoneNumber(phone) == null;

  /// Check if username is valid
  static bool isValidUsername(String username) =>
      validateUsername(username) == null;

  /// Check if URL is valid
  static bool isValidURL(String url) => validateURL(url) == null;
}
