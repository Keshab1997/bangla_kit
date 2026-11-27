import 'package:bangla_kit/bangla_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BanglaDigits', () {
    test('converts ASCII <-> Bangla digits and parses formatted strings', () {
      expect(BanglaDigits.toBangla('2026-11-27'), '২০২৬-১১-২৭');
      expect('12,500'.toBanglaDigits, '১২,৫০০');
      expect(BanglaDigits.toEnglish('₹১,২৫,০০০'), '₹1,25,000');
      expect('১২৩'.toEnglishDigits, '123');
      expect(BanglaDigits.tryParseDouble('₹১,২৫,০০০.৫০'), 125000.5);
      expect(BanglaDigits.tryParseInt('৳১২,০০০'), 12000);
      expect(BanglaDigits.tryParseDouble('invalid'), isNull);
    });
  });

  group('IndianCurrency', () {
    test('formats Indian grouping, Bangla digits, signs, and BDT', () {
      expect(IndianCurrency.format(500), '₹500');
      expect(IndianCurrency.format(125000), '₹1,25,000');
      expect(IndianCurrency.format(12500000), '₹1,25,00,000');
      expect(
        IndianCurrency.format(125000, banglaDigits: true),
        '₹১,২৫,০০০',
      );
      expect(
        IndianCurrency.format(-4500.5, decimals: 2),
        '-₹4,500.50',
      );
      expect(
        IndianCurrency.format(
          2500,
          currency: SouthAsianCurrency.bdt,
          banglaDigits: true,
          showSign: true,
        ),
        '+৳২,৫০০',
      );
    });

    test('formats compact Thousand / Lakh / Crore in EN and Bangla', () {
      expect(IndianCurrency.compact(1500), '₹1.5K');
      expect(IndianCurrency.compact(125000), '₹1.25L');
      expect(IndianCurrency.compact(125000, bangla: true), '₹১.২৫ লাখ');
      expect(IndianCurrency.compact(25000000), '₹2.5Cr');
      expect(IndianCurrency.compact(25000000, bangla: true), '₹২.৫ কোটি');
    });
  });

  group('BanglaNumberWords', () {
    test('converts integers and currency into Bengali and Indian English words',
        () {
      expect(BanglaNumberWords.toBangla(0), 'শূন্য');
      expect(BanglaNumberWords.toBangla(25), 'পঁচিশ');
      expect(BanglaNumberWords.toBangla(1500), 'এক হাজার পাঁচ শত');
      expect(
        BanglaNumberWords.toBanglaCurrency(1500),
        'এক হাজার পাঁচ শত টাকা',
      );
      expect(
        BanglaNumberWords.toBanglaCurrency(125.50),
        'এক শত পঁচিশ টাকা পঞ্চাশ পয়সা',
      );
      expect(
        BanglaNumberWords.toBangla(125000),
        'এক লাখ পঁচিশ হাজার',
      );
      expect(
        BanglaNumberWords.toIndianEnglish(125000),
        'One Lakh Twenty-Five Thousand',
      );
      expect(
        BanglaNumberWords.toIndianEnglishCurrency(1500),
        'One Thousand Five Hundred Rupees',
      );
    });
  });

  group('BanglaDate', () {
    test('formats Gregorian dates, weekdays, and time of day in Bangla', () {
      final dt = DateTime(2026, 11, 27, 14, 30); // Friday
      expect(BanglaDate.formatDate(dt), '২৭ নভেম্বর ২০২৬');
      expect(BanglaDate.formatDate(dt, bangla: false), '27 Nov 2026');
      expect(BanglaDate.formatShortDate(dt), '২৭ নভে');
      expect(BanglaDate.formatWeekdayDate(dt), 'শুক্রবার, ২৭ নভেম্বর ২০২৬');
      expect(BanglaDate.formatTime(dt), 'দুপুর ২:৩০');
      expect(BanglaDate.formatTime(DateTime(2026, 11, 27, 9, 5)), 'সকাল ৯:০৫');
    });

    test('formats past and future relative times / deadlines', () {
      final now = DateTime(2026, 11, 27, 12, 0);
      expect(
        BanglaDate.relative(now.subtract(const Duration(minutes: 5)), now: now),
        '৫ মিনিট আগে',
      );
      expect(
        BanglaDate.relative(now.subtract(const Duration(days: 1)), now: now),
        'গতকাল',
      );
      expect(
        BanglaDate.relative(now.add(const Duration(hours: 3)), now: now),
        'আজই শেষ',
      );
      expect(
        BanglaDate.relative(now.add(const Duration(days: 1)), now: now),
        'আগামীকাল',
      );
      expect(
        BanglaDate.relative(now.add(const Duration(days: 4)), now: now),
        '৪ দিন বাকি',
      );
      expect(
        BanglaDate.relative(
          now.add(const Duration(days: 4)),
          now: now,
          bangla: false,
        ),
        '4 days left',
      );
    });
  });

  group('bangla_kit widgets', () {
    testWidgets('BanglaLanguageSwitch, IndianCurrencyText, BanglaDeadlineChip',
        (WidgetTester tester) async {
      var isBangla = false;
      final now = DateTime(2026, 11, 27, 12, 0);

      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (BuildContext _, StateSetter setState) => Scaffold(
              body: Column(
                children: <Widget>[
                  BanglaLanguageSwitch(
                    isBangla: isBangla,
                    onChanged: (bool v) => setState(() => isBangla = v),
                  ),
                  IndianCurrencyText(125000, bangla: isBangla),
                  BanglaDeadlineChip(
                    deadline: now.add(const Duration(days: 3)),
                    now: now,
                    bangla: isBangla,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('₹1,25,000'), findsOneWidget);
      expect(find.text('3 days left'), findsOneWidget);

      await tester.tap(find.text('বাংলা'));
      await tester.pumpAndSettle();

      expect(find.text('₹১,২৫,০০০'), findsOneWidget);
      expect(find.text('৩ দিন বাকি'), findsOneWidget);
    });
  });
}
