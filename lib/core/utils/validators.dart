import 'package:exam_app_elevate/core/constants/app_strings.dart';

abstract class AppValidators {
  static final RegExp _usernameRegex = RegExp(r'^[A-Za-z0-9_]{3,20}$');
  static final RegExp _nameRegex = RegExp(
    r"^[A-Za-z\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]+(?:[ '-][A-Za-z\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]+)*$",
  );
  static final RegExp _egyptianPhoneRegex = RegExp(
    r'^(?:(?:\+20|0020)|0)?1[0125][0-9]{8}$',
  );
  static final RegExp _emailRegex = RegExp(
    r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$',
  );

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.emailRequired;
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return AppStrings.emailNotValid;
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value.length < 6 ||
        !value.contains(RegExp(r'[A-Z]')) ||
        !value.contains(RegExp(r'[0-9]'))) {
      return AppStrings.resetPasswordValidation;
    }
    return null;
  }

  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.usernameRequired;
    }
    if (!_usernameRegex.hasMatch(value.trim())) {
      return AppStrings.usernameNotValid;
    }
    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.nameRequired;
    }
    if (!_nameRegex.hasMatch(value.trim())) {
      return AppStrings.nameNotValid;
    }
    return null;
  }

  static String? firstName(String? value) => name(value);

  static String? lastName(String? value) => name(value);

  static String? egyptianPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.phoneRequired;
    }
    final normalizedValue = value.trim().replaceAll(RegExp(r'[\s()-]'), '');
    if (!_egyptianPhoneRegex.hasMatch(normalizedValue)) {
      return AppStrings.phoneNotValid;
    }
    return null;
  }

  static String? phone(String? value) => egyptianPhone(value);

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value != password) {
      return AppStrings.passwordsNotMatch;
    }
    return null;
  }
}
