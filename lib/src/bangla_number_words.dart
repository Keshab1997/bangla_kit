/// Converts integers & currency amounts into natural Bengali and Indian-English
/// words (using Thousand / Lakh / Crore — হাজার / লাখ / কোটি).
class BanglaNumberWords {
  const BanglaNumberWords._();

  static const List<String> _bn0To99 = <String>[
    'শূন্য',
    'এক',
    'দুই',
    'তিন',
    'চার',
    'পাঁচ',
    'ছয়',
    'সাত',
    'আট',
    'নয়',
    'দশ',
    'এগারো',
    'বারো',
    'তেরো',
    'চোদ্দ',
    'পনেরো',
    'ষোলো',
    'সতেরো',
    'আঠারো',
    'উনিশ',
    'বিশ',
    'একুশ',
    'বাইশ',
    'তেইশ',
    'চব্বিশ',
    'পঁচিশ',
    'ছাব্বিশ',
    'সাতাশ',
    'আটাশ',
    'ঊনত্রিশ',
    'ত্রিশ',
    'একত্রিশ',
    'বত্রিশ',
    'তেত্রিশ',
    'চৌত্রিশ',
    'পঁয়ত্রিশ',
    'ছত্রিশ',
    'সাঁইত্রিশ',
    'আটত্রিশ',
    'ঊনচল্লিশ',
    'চল্লিশ',
    'একচল্লিশ',
    'বিয়াল্লিশ',
    'তেতাল্লিশ',
    'চুয়াল্লিশ',
    'পঁয়তাল্লিশ',
    'ছেচল্লিশ',
    'সাতচল্লিশ',
    'আটচল্লিশ',
    'ঊনপঞ্চাশ',
    'পঞ্চাশ',
    'একান্ন',
    'বাহান্ন',
    'তিপ্পান্ন',
    'চুয়ান্ন',
    'পঞ্চান্ন',
    'ছাপ্পান্ন',
    'সাতান্ন',
    'আটান্ন',
    'ঊনষাট',
    'ষাট',
    'একষট্টি',
    'বাষট্টি',
    'তেষট্টি',
    'চৌষট্টি',
    'পঁয়ষট্টি',
    'ছেষট্টি',
    'সাতষট্টি',
    'আটষট্টি',
    'ঊনসত্তর',
    'সত্তর',
    'একাত্তর',
    'বাহাত্তর',
    'তিয়াত্তর',
    'চুয়াত্তর',
    'পঁচাত্তর',
    'ছিয়াত্তর',
    'সাতাত্তর',
    'আটাত্তর',
    'ঊনআশি',
    'আশি',
    'একাশি',
    'বিরাশি',
    'তিরাশি',
    'চুরাশি',
    'পঁচাশি',
    'ছিয়াশি',
    'সাতাশি',
    'অষ্টাশি',
    'ঊননব্বই',
    'নব্বই',
    'একানব্বই',
    'বিরানব্বই',
    'তিরানব্বই',
    'চুরানব্বই',
    'পঁচানব্বই',
    'ছিয়ানব্বই',
    'সাতানব্বই',
    'আটানব্বই',
    'নিরানব্বই',
  ];

  static const List<String> _enUnder20 = <String>[
    'Zero',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine',
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen',
  ];

  static const List<String> _enTens = <String>[
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety',
  ];

  /// Converts an integer into Bengali words (e.g. `1500` -> `এক হাজার পাঁচ শত`).
  static String toBangla(int number) {
    if (number == 0) return _bn0To99[0];
    if (number < 0) return 'মাইনাস ${toBangla(-number)}';

    final parts = <String>[];
    var n = number;

    if (n >= 10000000) {
      parts.add('${toBangla(n ~/ 10000000)} কোটি');
      n %= 10000000;
    }
    if (n >= 100000) {
      parts.add('${_bn0To99[n ~/ 100000]} লাখ');
      n %= 100000;
    }
    if (n >= 1000) {
      parts.add('${_bn0To99[n ~/ 1000]} হাজার');
      n %= 1000;
    }
    if (n >= 100) {
      parts.add('${_bn0To99[n ~/ 100]} শত');
      n %= 100;
    }
    if (n > 0) {
      parts.add(_bn0To99[n]);
    }
    return parts.join(' ');
  }

  /// Converts a currency amount into Bengali words
  /// (e.g. `1500.50` -> `এক হাজার পাঁচ শত টাকা পঞ্চাশ পয়সা`).
  static String toBanglaCurrency(
    num amount, {
    String unit = 'টাকা',
    String subunit = 'পয়সা',
  }) {
    final negative = amount < 0;
    final absVal = amount.abs();
    final whole = absVal.floor();
    final paise = ((absVal - whole) * 100).round();

    final buf = StringBuffer();
    if (negative) buf.write('মাইনাস ');
    buf.write('${toBangla(whole)} $unit');
    if (paise > 0) {
      buf.write(' ${toBangla(paise)} $subunit');
    }
    return buf.toString();
  }

  /// Converts an integer into Indian-English words
  /// (e.g. `125000` -> `One Lakh Twenty-Five Thousand`).
  static String toIndianEnglish(int number) {
    if (number == 0) return _enUnder20[0];
    if (number < 0) return 'Minus ${toIndianEnglish(-number)}';

    final parts = <String>[];
    var n = number;

    if (n >= 10000000) {
      parts.add('${toIndianEnglish(n ~/ 10000000)} Crore');
      n %= 10000000;
    }
    if (n >= 100000) {
      parts.add('${_enTwoDigits(n ~/ 100000)} Lakh');
      n %= 100000;
    }
    if (n >= 1000) {
      parts.add('${_enTwoDigits(n ~/ 1000)} Thousand');
      n %= 1000;
    }
    if (n >= 100) {
      parts.add('${_enUnder20[n ~/ 100]} Hundred');
      n %= 100;
    }
    if (n > 0) {
      parts.add(_enTwoDigits(n));
    }
    return parts.join(' ');
  }

  /// Converts a currency amount into Indian-English words
  /// (e.g. `1500` -> `One Thousand Five Hundred Rupees`).
  static String toIndianEnglishCurrency(
    num amount, {
    String unit = 'Rupees',
    String subunit = 'Paise',
  }) {
    final negative = amount < 0;
    final absVal = amount.abs();
    final whole = absVal.floor();
    final paise = ((absVal - whole) * 100).round();

    final buf = StringBuffer();
    if (negative) buf.write('Minus ');
    buf.write('${toIndianEnglish(whole)} $unit');
    if (paise > 0) {
      buf.write(' and ${toIndianEnglish(paise)} $subunit');
    }
    return buf.toString();
  }

  static String _enTwoDigits(int n) {
    if (n < 20) return _enUnder20[n];
    final tens = _enTens[n ~/ 10];
    final ones = n % 10;
    return ones == 0 ? tens : '$tens-${_enUnder20[ones]}';
  }
}
