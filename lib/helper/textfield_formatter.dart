import 'package:flutter/services.dart';

class CapitalizeFirstLetterFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.isNotEmpty
          ? newValue.text[0].toUpperCase() + newValue.text.substring(1)
          : newValue.text,
      selection: newValue.selection,
    );
  }
}

class SpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Deny space at the beginning of the text
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    }
    return newValue;
  }
}