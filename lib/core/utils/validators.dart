class Validators {
  static String? name(String? v) =>
      (v ?? '').trim().length < 3 ? 'Enter your full name' : null;
  static String? email(String? v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((v ?? '').trim())
          ? null
          : 'Enter a valid email address';
  static String? phone(String? v) =>
      RegExp(r'^9[678]\d{8}$').hasMatch(v ?? '')
          ? null
          : 'Enter a 10-digit mobile number';
  static String? code(String? v) =>
      RegExp(r'^\d{6}$').hasMatch(v ?? '') ? null : 'Enter the 6-digit code';
  static String? password(String? v) =>
      (v ?? '').length < 8 ? 'Use at least 8 characters' : null;
}
