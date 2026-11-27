# `bangla_kit`

Zero-dependency **Bengali (বাংলা) & Indian formatting + UI toolkit** for Flutter — built for khata/finance ledgers, job/exam trackers, quizzes, and bilingual Indian/Bangladeshi apps.

---

## Features

- **Zero third-party dependencies** — pure Flutter/Dart, works on Android, iOS, Web, and Desktop with zero dependency conflicts.
- **Bangla Digits (`BanglaDigits`)**: `125000` ↔ `১২৫০০০` + tolerant parser (`₹১,২৫,০০০.৫০` → `125000.5`).
- **Indian Currency (`IndianCurrency`)**: Authentic `##,##,###` grouping (`₹1,25,000` / `₹১,২৫,০০০` / `৳২,৫০০`) + compact Lakh/Crore (`₹1.25L`, `₹১.২৫ লাখ`, `₹২.৫ কোটি`).
- **Number-to-Words (`BanglaNumberWords`)**:
  - `1500` → `এক হাজার পাঁচ শত টাকা`
  - `125000` → `One Lakh Twenty-Five Thousand`
- **Bangla Dates & Deadlines (`BanglaDate`)**:
  - `২৭ নভেম্বর ২০২৬` · `শুক্রবার, ২৭ নভেম্বর ২০২৬` · `দুপুর ২:৩০`
  - Past & future relative phrasing: `৫ মিনিট আগে`, `গতকাল`, `আজই শেষ`, `আগামীকাল`, `৩ দিন বাকি`
- **Ready-made Material 3 Widgets**:
  - `BanglaLanguageSwitch` (`EN | বাংলা` pill toggle)
  - `IndianCurrencyText`
  - `BanglaDeadlineChip` (urgency-colored deadline badge)

---

## Installation

```yaml
dependencies:
  bangla_kit:
    git:
      url: https://github.com/Keshab1997/bangla_kit.git
```

---

## Quick Examples

```dart
import 'package:bangla_kit/bangla_kit.dart';

// 1. Indian currency & compact Lakh/Crore
IndianCurrency.format(125000);                         // ₹1,25,000
IndianCurrency.format(125000, banglaDigits: true);     // ₹১,২৫,০০০
IndianCurrency.compact(125000, bangla: true);          // ₹১.২৫ লাখ

// 2. Number to words (Khata / Invoices / Receipts)
BanglaNumberWords.toBanglaCurrency(1500);              // এক হাজার পাঁচ শত টাকা
BanglaNumberWords.toIndianEnglishCurrency(1500);       // One Thousand Five Hundred Rupees

// 3. Dates & Deadlines
BanglaDate.formatDate(DateTime(2026, 11, 27));         // ২৭ নভেম্বর ২০২৬
BanglaDate.relative(deadline, bangla: true);           // ৩ দিন বাকি

// 4. Widgets
BanglaLanguageSwitch(isBangla: isBangla, onChanged: setBangla);
IndianCurrencyText(125000, bangla: isBangla);
BanglaDeadlineChip(deadline: jobDeadline, bangla: isBangla);
```

---

## License

MIT © Keshab Sarkar
