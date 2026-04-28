// ignore_for_file: file_names

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';

class AppValidations {
  String? withdrawss(String value){
    if (value == null || value.isEmpty) {
      return 'Network Type is Required'.tr();
    }
    return null;
  }

  String? username(String text) {
    String pattern = r'^[A-Za-z ]+$';
    RegExp regExp = RegExp(pattern);
    if (text.isEmpty) {
      return "user_name_required".tr();
    }
    // else if (!regExp.hasMatch(text)) {
    //   return "Invalid Format";
    // }
    else {
      return null;
    }
  }

  String? bio(String text) {
    String pattern = r'^[A-Za-z ]+$';
    RegExp regExp = RegExp(pattern);
    if (text.isEmpty) {
      return "bio_is_required".tr();
    }
    // else if (!regExp.hasMatch(text)) {
    //   return "Invalid Format";
    // }
    else {
      return null;
    }
  }

  String? email(String text) {
    String pattern =
        // r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'; // Regex for email validation
    r"^[a-zA-Z0-9]+(?:[._%+-][a-zA-Z0-9]+)*@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
    RegExp regExp = RegExp(pattern);
    if (text.isEmpty) {
      return "email_addres_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "email_invalid".tr();
    } else {
      return null;
    }
  }

  String? loginPassword(String text) {
    if (text.isEmpty) {
      return "password_required".tr();
    } else if (text.length < 6) {
      return "password_must_be_at_least_characters_long".tr();
    }
    return null;
  }



  String? newPassword(String text) {
    // String pattern =
    //     r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$%\^&\*\(\)_\-\+=\[\]\{\}\|\\:;"<>,.?/~]).{12,}$';
    // String pattern =[a-zA-Z0-9@#\$]
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$%\^&\*\(\)_\-\+=\[\]\{\}\|\\:;"<>,.?/~]).{8,}$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return 'new_password_required'.tr();
    } else if (!regExp.hasMatch(text)) {
      return "new_password_invalid".tr();
    }
    return null;
  }


  String? currentPassword(String text) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$%\^&\*\(\)_\-\+=\[\]\{\}\|\\:;"<>,.?/~]).{8,}$';
    // String pattern =
    //     r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&%*~]).{8,}$';
    RegExp regExp = RegExp(pattern);
    if (text.isEmpty) {
      return 'current_password_required'.tr();
    } else if (!regExp.hasMatch(text)) {
      return "current_password_invalid".tr();
    }
    return null;
  }

  String? confirmPassword(String originalPassword, String confirmPassword) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$%\^&\*\(\)_\-\+=\[\]\{\}\|\\:;"<>,.?/~]).{8,}$';
    // String pattern =
    //     r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&%*~]).{8,}$';
    RegExp regExp = RegExp(pattern);
    if (confirmPassword.isEmpty) {
      return 'confirm_password_required'.tr();
    } else if (!regExp.hasMatch(confirmPassword)) {
      return "confirm_password_invalid".tr();
    }
    else if (originalPassword != confirmPassword) {
      return 'confirm_passwords_do_not_match'.tr();
    }
    return null;
  }

  String? oldPassword(String text) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$%\^&\*\(\)_\-\+=\[\]\{\}\|\\:;"<>,.?/~]).{8,}$';
    // String pattern =
    //     r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[@#$]).{8,}$';

    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return 'required_old_password'.tr();
    } else if (!regExp.hasMatch(text)) {
      return "old_password_invalid".tr();
    }
    return null;
  }

  String? validateOtp(String? val) {
    if (val == null || val.isEmpty) {
      return 'otp_required'.tr();
    }
    if (val.length != 6) {
      return 'otp_must_be_exactly_digits'.tr();
    }
    // if (!RegExp(r'^\d{6}$').hasMatch(val)) {
    //   return 'OTP must be numeric';
    // }
    return null;
  }

  String? transferAdd(String text) {
    if (text.isEmpty) {
      return "transfer_address_is_required".tr();
    }
    else if (text.length < 6) {
      return "password_must_be_at_least_characters_long".tr();
    }
    return null;
  }

  String? transferAmount(String text) {
    if (text.isEmpty) {
      return "transfer_amount_is_required".tr();
    }
    // else if (text.length < 6) {
    //   return "Password must be at least 6 characters long";
    // }
    return null;
  }

  String? firstName(String text) {
    // Regex pattern to allow only letters (uppercase/lowercase) and spaces
    String pattern = r'^[A-Za-z ]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "first_name_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_format_letter_allowed".tr();
    }
    return null;
  }

  String? lastName(String text) {
    // Regex pattern to allow only letters (uppercase/lowercase) and spaces
    String pattern = r'^[A-Za-z ]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "last_name_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_format_letter_allowed".tr();
    }
    return null;
  }

  String? documentNumber(String text) {
    String pattern = r'^[a-zA-Z0-9]{8,}$'; // Alphanumeric, min 8 chars
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "document_number_is_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_document_number_must_be_alphanumeric_and_at_least_characters".tr();
    }
    return null;
  }

  String? authenticationCodeTextFiled(String text) {
    String pattern =r'^\d{0,8}(\.\d{0,8})?'; // Alphanumeric, min 8 chars
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "please_google_verification_code".tr();
    } else if (!regExp.hasMatch(text)) {
      return "google_verification_code_must_be_digits".tr();
    }
    return null;
  }

  String? otpValidation(String text) {
    String pattern = r'^\d{6}$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "otp_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_otp_must_be_digits".tr();
    }
    return null;
  }

  String? addressValidation(String text) {
    // Regex to allow letters, numbers, spaces, and common punctuation
    String pattern = r'^[a-zA-Z0-9\s,.\-#]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "address_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_address_characters".tr();
    }
    return null;
  }

  String? antiPhishingCodeValidation(String text) {
    String pattern = r'^[a-zA-Z0-9\-]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "anti_phishing_code_is_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "anti_phis_ing_code_use_only_letters_numbers_and_dashes".tr();
    }
    return null;
  }

  String? expiryDate(String text) {
    String pattern = r'^(0[1-9]|1[0-2])\/([0-9]{2})$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "expiry_date_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_expirt_format".tr();
    } else {
      final parts = text.split('/');
      final month = int.parse(parts[0]);
      final year = int.parse('20${parts[1]}');
      final now = DateTime.now();
      if (DateTime(year, month).isBefore(DateTime(now.year, now.month))) {
        return "expiry_date_future".tr();
      }
    }
    return null;
  }

  String? dateOfBirthValidate(String text) {
    String pattern = r'^\d{4}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "date_birth_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_date_of_birth_format".tr();
    } else {
      final parts = text.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final day = int.parse(parts[2]);
      final now = DateTime.now();
      final dob = DateTime(year, month, day);

      if (dob.isAfter(now)) {
        return "date_birth_future".tr();
      }
      if (now.year - dob.year > 150) {
        return "date_birth_past".tr();
      }
    }
    return null;
  }

  String? validateTitle(String text) {
    String pattern = r'^[A-Za-z0-9 .,!?\\"-]+$';
    // String pattern = r'^[A-Za-z ]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "title_required".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_format_0nly_letters_dot_question_mark_and_spaces_are_allowed".tr();
    }
    return null;
  }


  String? validateMessage(String text) {
     String pattern = r'^[A-Za-z0-9 .,!?\\"-]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "message_required".tr();
    } else if (text.length < 5) {
      return "message_should_be_at_least_characters_long".tr();
    } else if (!regExp.hasMatch(text)) {
      return "invalid_format_only_letters_numbers_spaces_and_common_punctuation_are_allowed".tr();
    }
    return null;
  }

  String? stakeAmount(String text) {
    String pattern = r'^[0-9@\$]+$';
    RegExp regExp = RegExp(pattern);

    if (text.isEmpty) {
      return "stake_amount_is_required".tr();
    }
    else if (!regExp.hasMatch(text)) {
      return "stake_amount_invalid_format".tr();
    }
    else {
      return null;
    }
  }

  String? marketSearch(String text) {
    String pattern = r'[a-zA-Z]';
    RegExp regExp = RegExp(pattern);
    if (text.isEmpty) {
      return "user_name_required".tr();
    }
    // else if (!regExp.hasMatch(text)) {
    //   return "Invalid Format";
    // }
    else {
      return null;
    }
  }



}
class DecimalValueTextInputFormatter extends TextInputFormatter {
  final RegExp _regExp = RegExp(r'^\d+\.?\d{0,6}$');
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    // Ensure only one dot is allowed
    if (newValue.text.indexOf('.') != newValue.text.lastIndexOf('.')) {
      return oldValue;
    }
    // Ensure up to six digits after the decimal point
    final String newText = newValue.text;
    if (_regExp.hasMatch(newText)) {
      return newValue;
    }

    return oldValue;
  }
}