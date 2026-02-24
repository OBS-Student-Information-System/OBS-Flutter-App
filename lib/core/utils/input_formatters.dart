import 'package:flutter/services.dart';

/// Formats phone numbers as 05XX XXX XX XX
class PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;

    String cleanText = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (cleanText.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Force starting with 05
    if (!cleanText.startsWith('0')) {
      cleanText = '05$cleanText';
    } else if (cleanText.length > 1 && !cleanText.startsWith('05')) {
      cleanText = '05${cleanText.substring(2)}';
    }

    // Limit to 11 digits
    if (cleanText.length > 11) {
      cleanText = cleanText.substring(0, 11);
    }

    final buffer = StringBuffer();
    for (int i = 0; i < cleanText.length; i++) {
      if (i == 4 || i == 7 || i == 9) {
        buffer.write(' ');
      }
      buffer.write(cleanText[i]);
    }

    final newFormattedText = buffer.toString();
    return TextEditingValue(
      text: newFormattedText,
      selection: TextSelection.collapsed(offset: newFormattedText.length),
    );
  }
}

/// Formats IBAN as TRXX XXXX XXXX XXXX XXXX XXXX XX
class IbanInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;

    String cleanText =
        newValue.text.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toUpperCase();

    if (cleanText.isEmpty) {
      return newValue.copyWith(text: '');
    }

    if (!cleanText.startsWith('TR')) {
      cleanText = 'TR$cleanText';
    }

    // IBAN is 26 characters max in Turkey
    if (cleanText.length > 26) {
      cleanText = cleanText.substring(0, 26);
    }

    final buffer = StringBuffer();
    for (int i = 0; i < cleanText.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(cleanText[i]);
    }

    final newFormattedText = buffer.toString();
    return TextEditingValue(
      text: newFormattedText,
      selection: TextSelection.collapsed(offset: newFormattedText.length),
    );
  }
}
