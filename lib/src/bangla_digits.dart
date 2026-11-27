/// Fast conversion & parsing utilities between ASCII (`0-9`) and Bengali (`০-৯`)
/// numerals.
class BanglaDigits {
  const BanglaDigits._();

  static const String _bnDigits = '০১২৩৪৫৬৭৮৯';

  /// Converts all ASCII digits `0-9` in [input] to Bengali digits `০-৯`.
  static String toBangla(Object input) {
    final text = input.toString();
    final buf = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final code = text.codeUnitAt(i);
      if (code >= 0x30 && code <= 0x39) {
        buf.write(_bnDigits[code - 0x30]);
      } else {
        buf.writeCharCode(code);
      }
    }
    return buf.toString();
  }

  /// Converts all Bengali digits `০-৯` in [input] to ASCII digits `0-9`.
  static String toEnglish(String input) {
    final buf = StringBuffer();
    for (var i = 0; i < input.length; i++) {
      final code = input.codeUnitAt(i);
      if (code >= 0x09E6 && code <= 0x09EF) {
        buf.writeCharCode(0x30 + (code - 0x09E6));
      } else {
        buf.writeCharCode(code);
      }
    }
    return buf.toString();
  }

  /// Parses a numeric string containing Bengali or ASCII digits, optional
  /// commas, and optional currency symbols (`₹`, `৳`, spaces) into a `double`.
  static double? tryParseDouble(String input) {
    final normalized = toEnglish(input)
        .replaceAll('₹', '')
        .replaceAll('৳', '')
        .replaceAll(',', '')
        .replaceAll(' ', '')
        .trim();
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  /// Parses an integer string containing Bengali or ASCII digits and commas.
  static int? tryParseInt(String input) {
    final normalized = toEnglish(input)
        .replaceAll('₹', '')
        .replaceAll('৳', '')
        .replaceAll(',', '')
        .replaceAll(' ', '')
        .trim();
    if (normalized.isEmpty) return null;
    return int.tryParse(normalized);
  }
}

/// Ergonomic string extensions for Bengali/English numeral conversion.
extension BanglaDigitsStringX on String {
  String get toBanglaDigits => BanglaDigits.toBangla(this);
  String get toEnglishDigits => BanglaDigits.toEnglish(this);
}
