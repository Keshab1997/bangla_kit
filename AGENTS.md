# AGENTS.md — `bangla_kit`

## Package Overview
`bangla_kit` is a zero-third-party-dependency Flutter/Dart package providing:
- `BanglaDigits`: ASCII <-> Bengali numeral conversion & parsing
- `IndianCurrency`: Indian comma grouping (`₹1,25,000` / `₹১,২৫,০০০`), BDT (`৳`), and Lakh/Crore compact formatting
- `BanglaNumberWords`: Bengali & Indian-English number-to-words (up to Crore / কোটি)
- `BanglaDate`: Bengali dates, natural time-of-day (`সকাল`, `দুপুর`, `রাত`), and past/future relative & deadline phrasing
- Widgets: `BanglaLanguageSwitch`, `IndianCurrencyText`, `BanglaDeadlineChip`

## Guardrails
- Keep **zero** third-party runtime dependencies so any Flutter app can depend on `bangla_kit` with zero conflicts.
- Run `python3 tool/preflight.py`, `flutter analyze --fatal-infos`, and `flutter test` before pushing shared-surface changes.
