import 'bangla_digits.dart';

/// Bengali Gregorian date, time-of-day, and relative time / deadline formatter.
class BanglaDate {
  const BanglaDate._();

  static const List<String> monthsBn = <String>[
    'জানুয়ারি',
    'ফেব্রুয়ারি',
    'মার্চ',
    'এপ্রিল',
    'মে',
    'জুন',
    'জুলাই',
    'আগস্ট',
    'সেপ্টেম্বর',
    'অক্টোবর',
    'নভেম্বর',
    'ডিসেম্বর',
  ];

  static const List<String> monthsShortBn = <String>[
    'জানু',
    'ফেব্রু',
    'মার্চ',
    'এপ্রি',
    'মে',
    'জুন',
    'জুলা',
    'আগ',
    'সেপ্টে',
    'অক্টো',
    'নভে',
    'ডিসে',
  ];

  static const List<String> monthsEn = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// ISO weekday names (`1` = Monday .. `7` = Sunday).
  static const List<String> weekdaysBn = <String>[
    'সোমবার',
    'মঙ্গলবার',
    'বুধবার',
    'বৃহস্পতিবার',
    'শুক্রবার',
    'শনিবার',
    'রবিবার',
  ];

  static const List<String> weekdaysEn = <String>[
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// Formats `2026-11-27` as `২৭ নভেম্বর ২০২৬` (or `27 Nov 2026` when `bangla: false`).
  static String formatDate(DateTime date, {bool bangla = true}) {
    if (!bangla) {
      return '${date.day} ${monthsEn[date.month - 1]} ${date.year}';
    }
    final d = BanglaDigits.toBangla(date.day);
    final m = monthsBn[date.month - 1];
    final y = BanglaDigits.toBangla(date.year);
    return '$d $m $y';
  }

  /// Formats `2026-11-27` as `২৭ নভে` (or `27 Nov`).
  static String formatShortDate(DateTime date, {bool bangla = true}) {
    if (!bangla) {
      return '${date.day} ${monthsEn[date.month - 1]}';
    }
    return '${BanglaDigits.toBangla(date.day)} ${monthsShortBn[date.month - 1]}';
  }

  /// Formats `2026-11-27` as `শুক্রবার, ২৭ নভেম্বর ২০২৬`.
  static String formatWeekdayDate(DateTime date, {bool bangla = true}) {
    final dayName = bangla
        ? weekdaysBn[date.weekday - 1]
        : weekdaysEn[date.weekday - 1];
    return '$dayName, ${formatDate(date, bangla: bangla)}';
  }

  /// Formats time of day naturally in Bengali (`সকাল ৯:০৫`, `দুপুর ২:৩০`, `রাত ৯:১৫`)
  /// or 12-hour English (`9:05 AM`).
  static String formatTime(DateTime date, {bool bangla = true}) {
    final h24 = date.hour;
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    final mm = date.minute.toString().padLeft(2, '0');
    if (!bangla) {
      final suffix = h24 < 12 ? 'AM' : 'PM';
      return '$h12:$mm $suffix';
    }
    final period = _bnPeriod(h24);
    return '$period ${BanglaDigits.toBangla('$h12:$mm')}';
  }

  /// Formats past timestamps (`৫ মিনিট আগে`, `গতকাল`, `৩ দিন আগে`) AND future
  /// deadlines (`আজই শেষ`, `আগামীকাল`, `৩ দিন বাকি`, `২ সপ্তাহ বাকি`).
  static String relative(
    DateTime target, {
    DateTime? now,
    bool bangla = true,
  }) {
    final ref = now ?? DateTime.now();
    final diff = target.difference(ref);

    if (diff.isNegative) {
      final past = diff.abs();
      if (past.inSeconds < 60) {
        return bangla ? 'এইমাত্র' : 'Just now';
      }
      if (past.inMinutes < 60) {
        final m = past.inMinutes;
        return bangla
            ? '${BanglaDigits.toBangla(m)} মিনিট আগে'
            : '${m}m ago';
      }
      if (past.inHours < 24) {
        final h = past.inHours;
        return bangla
            ? '${BanglaDigits.toBangla(h)} ঘণ্টা আগে'
            : '${h}h ago';
      }
      final days = _calendarDayDiff(target, ref).abs();
      if (days <= 1) {
        return bangla ? 'গতকাল' : 'Yesterday';
      }
      if (days < 7) {
        return bangla
            ? '${BanglaDigits.toBangla(days)} দিন আগে'
            : '$days days ago';
      }
      if (days < 30) {
        final w = days ~/ 7;
        return bangla
            ? '${BanglaDigits.toBangla(w)} সপ্তাহ আগে'
            : '$w ${w == 1 ? 'week' : 'weeks'} ago';
      }
      return formatDate(target, bangla: bangla);
    }

    // Future / Deadline phrasing
    final calDays = _calendarDayDiff(ref, target);
    if (calDays == 0) {
      if (diff.inHours < 1) {
        final mins = diff.inMinutes.clamp(1, 59);
        return bangla
            ? '${BanglaDigits.toBangla(mins)} মিনিট বাকি'
            : '${mins}m left';
      }
      return bangla ? 'আজই শেষ' : 'Due today';
    }
    if (calDays == 1) {
      return bangla ? 'আগামীকাল' : 'Tomorrow';
    }
    if (calDays < 7) {
      return bangla
          ? '${BanglaDigits.toBangla(calDays)} দিন বাকি'
          : '$calDays days left';
    }
    if (calDays < 30) {
      final weeks = calDays ~/ 7;
      return bangla
          ? '${BanglaDigits.toBangla(weeks)} সপ্তাহ বাকি'
          : '$weeks ${weeks == 1 ? 'week' : 'weeks'} left';
    }
    return formatDate(target, bangla: bangla);
  }

  static int _calendarDayDiff(DateTime a, DateTime b) {
    final da = DateTime(a.year, a.month, a.day);
    final db = DateTime(b.year, b.month, b.day);
    return db.difference(da).inDays;
  }

  static String _bnPeriod(int hour) {
    if (hour >= 4 && hour < 6) return 'ভোর';
    if (hour >= 6 && hour < 12) return 'সকাল';
    if (hour >= 12 && hour < 15) return 'দুপুর';
    if (hour >= 15 && hour < 18) return 'বিকেল';
    if (hour >= 18 && hour < 20) return 'সন্ধ্যা';
    return 'রাত';
  }
}
