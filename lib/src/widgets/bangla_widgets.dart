import 'package:flutter/material.dart';

import '../bangla_date.dart';
import '../indian_currency.dart';

/// Compact pill toggle switching cleanly between English (`EN`) and Bengali (`বাংলা`).
class BanglaLanguageSwitch extends StatelessWidget {
  const BanglaLanguageSwitch({
    super.key,
    required this.isBangla,
    required this.onChanged,
    this.enLabel = 'EN',
    this.bnLabel = 'বাংলা',
  });

  final bool isBangla;
  final ValueChanged<bool> onChanged;
  final String enLabel;
  final String bnLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _PillItem(
            label: enLabel,
            selected: !isBangla,
            onTap: () {
              if (isBangla) onChanged(false);
            },
          ),
          _PillItem(
            label: bnLabel,
            selected: isBangla,
            onTap: () {
              if (!isBangla) onChanged(true);
            },
          ),
        ],
      ),
    );
  }
}

class _PillItem extends StatelessWidget {
  const _PillItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected ? colors.onPrimary : colors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

/// Drop-in text widget formatting an amount with [IndianCurrency].
class IndianCurrencyText extends StatelessWidget {
  const IndianCurrencyText(
    this.amount, {
    super.key,
    this.currency = SouthAsianCurrency.inr,
    this.customSymbol,
    this.bangla = false,
    this.compact = false,
    this.decimals,
    this.showSign = false,
    this.style,
    this.textAlign,
  });

  final num amount;
  final SouthAsianCurrency currency;
  final String? customSymbol;
  final bool bangla;
  final bool compact;
  final int? decimals;
  final bool showSign;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final formatted = compact
        ? IndianCurrency.compact(
            amount,
            currency: currency,
            customSymbol: customSymbol,
            bangla: bangla,
          )
        : IndianCurrency.format(
            amount,
            currency: currency,
            customSymbol: customSymbol,
            decimals: decimals,
            banglaDigits: bangla,
            showSign: showSign,
          );
    return Text(formatted, style: style, textAlign: textAlign);
  }
}

/// Urgency-colored chip displaying a future deadline (`আজই শেষ`, `৩ দিন বাকি`,
/// `Deadline passed`) — ideal for job/exam/bill trackers.
class BanglaDeadlineChip extends StatelessWidget {
  const BanglaDeadlineChip({
    super.key,
    required this.deadline,
    this.now,
    this.bangla = true,
  });

  final DateTime deadline;
  final DateTime? now;
  final bool bangla;

  @override
  Widget build(BuildContext context) {
    final ref = now ?? DateTime.now();
    final diff = deadline.difference(ref);
    final colors = Theme.of(context).colorScheme;

    final Color bg;
    final Color fg;
    final String label;

    if (diff.isNegative) {
      bg = colors.surfaceContainerHighest;
      fg = colors.onSurfaceVariant;
      label = bangla ? 'সময় শেষ' : 'Expired';
    } else if (diff.inDays <= 2) {
      bg = colors.errorContainer;
      fg = colors.onErrorContainer;
      label = BanglaDate.relative(deadline, now: ref, bangla: bangla);
    } else {
      bg = colors.primaryContainer;
      fg = colors.onPrimaryContainer;
      label = BanglaDate.relative(deadline, now: ref, bangla: bangla);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.schedule_rounded, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
