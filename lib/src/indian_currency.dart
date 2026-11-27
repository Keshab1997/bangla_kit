import 'bangla_digits.dart';

/// Common South Asian currency presets.
enum SouthAsianCurrency {
  inr('₹'),
  bdt('৳');

  const SouthAsianCurrency(this.symbol);
  final String symbol;
}

/// Indian numbering system formatter (`1,25,000`, Lakh/Crore compact notation)
/// with optional Bengali numeral output.
class IndianCurrency {
  const IndianCurrency._();

  /// Formats [amount] with Indian comma grouping (`##,##,###`) and a currency
  /// symbol (defaults to `₹`).
  ///
  /// Examples:
  /// - `IndianCurrency.format(125000)` -> `₹1,25,000`
  /// - `IndianCurrency.format(125000, banglaDigits: true)` -> `₹১,২৫,০০০`
  /// - `IndianCurrency.format(1250.5, decimals: 2)` -> `₹1,250.50`
  /// - `IndianCurrency.format(500, currency: SouthAsianCurrency.bdt)` -> `৳500`
  static String format(
    num amount, {
    SouthAsianCurrency currency = SouthAsianCurrency.inr,
    String? customSymbol,
    int? decimals,
    bool banglaDigits = false,
    bool showSign = false,
  }) {
    final symbol = customSymbol ?? currency.symbol;
    final isNegative = amount < 0;
    final absVal = amount.abs();
    final formattedNum = formatNumber(
      absVal,
      decimals: decimals,
      banglaDigits: banglaDigits,
    );
    final sign = isNegative
        ? '-'
        : (showSign && amount > 0)
            ? '+'
            : '';
    return '$sign$symbol$formattedNum';
  }

  /// Formats [value] with Indian comma grouping (`12,34,567`) without a symbol.
  static String formatNumber(
    num value, {
    int? decimals,
    bool banglaDigits = false,
  }) {
    final isNegative = value < 0;
    final absVal = value.abs();

    final String fixed;
    if (decimals != null) {
      fixed = absVal.toStringAsFixed(decimals);
    } else if (absVal == absVal.truncateToDouble()) {
      fixed = absVal.toInt().toString();
    } else {
      // Trim trailing zeros cleanly up to 2 decimal places by default.
      fixed = absVal
          .toStringAsFixed(2)
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
    }

    final parts = fixed.split('.');
    final intPart = parts[0];
    final decPart = parts.length > 1 ? '.${parts[1]}' : '';

    final grouped = _groupIndian(intPart);
    final result = '${isNegative ? '-' : ''}$grouped$decPart';
    return banglaDigits ? BanglaDigits.toBangla(result) : result;
  }

  /// Formats [amount] using Indian compact units (Thousand / Lakh / Crore).
  ///
  /// Examples:
  /// - `IndianCurrency.compact(125000)` -> `₹1.25L`
  /// - `IndianCurrency.compact(125000, bangla: true)` -> `₹১.২৫ লাখ`
  /// - `IndianCurrency.compact(25000000, bangla: true)` -> `₹২.৫ কোটি`
  static String compact(
    num amount, {
    SouthAsianCurrency currency = SouthAsianCurrency.inr,
    String? customSymbol,
    bool bangla = false,
    int maxDecimals = 2,
  }) {
    final symbol = customSymbol ?? currency.symbol;
    final isNegative = amount < 0;
    final absVal = amount.abs().toDouble();
    final sign = isNegative ? '-' : '';

    String formatUnit(double scaled, String enSuffix, String bnSuffix) {
      final numStr = scaled
          .toStringAsFixed(maxDecimals)
          .replaceFirst(RegExp(r'\.?0+$'), '');
      final rendered = bangla ? BanglaDigits.toBangla(numStr) : numStr;
      final suffix = bangla ? bnSuffix : enSuffix;
      return '$sign$symbol$rendered$suffix';
    }

    if (absVal >= 1e7) {
      return formatUnit(absVal / 1e7, 'Cr', ' কোটি');
    }
    if (absVal >= 1e5) {
      return formatUnit(absVal / 1e5, 'L', ' লাখ');
    }
    if (absVal >= 1e3) {
      return formatUnit(absVal / 1e3, 'K', ' হাজার');
    }
    return format(
      amount,
      currency: currency,
      customSymbol: customSymbol,
      banglaDigits: bangla,
    );
  }

  static String _groupIndian(String digits) {
    if (digits.length <= 3) return digits;
    final lastThree = digits.substring(digits.length - 3);
    var rest = digits.substring(0, digits.length - 3);
    final groups = <String>[];
    while (rest.length > 2) {
      groups.add(rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) {
      groups.add(rest);
    }
    return '${groups.reversed.join(',')},$lastThree';
  }
}
