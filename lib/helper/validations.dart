import 'package:easy_localization/easy_localization.dart';

class Validations {
  static bool emailValidation(String value) {
    String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(value);
  }

  static bool validCharacters(String value) {
    RegExp regex = RegExp(r'^[a-zA-Z0-9]+$');
    return regex.hasMatch(value);
  }

  static bool validatePhoneNumber(String value){
    String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }

  static userNameValidator(String? value) {
    if (value!.isEmpty) {
      return 'pleaseEnterAUserName'.tr();
    } else {
      return null;
    }
  }

  static bool validateStructure(String password) {
    if (password.length < 8) {
      // Password length is less than 8 characters
      return false;
    }

    // Regular expressions to match at least 1 number and 1 special character
    RegExp numberRegex = RegExp(r'[0-9]');
    RegExp specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

    if (!numberRegex.hasMatch(password)) {
      // No number found in the password
      return false;
    }

    if (!specialCharRegex.hasMatch(password)) {
      // No special character found in the password
      return false;
    }

    // Password meets all criteria
    return true;
  }

}
