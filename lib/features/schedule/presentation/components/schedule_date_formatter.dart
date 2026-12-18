import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';

class ScheduleDateFormatter {
  ScheduleDateFormatter._();

  static String monthName(AppLocalizations l10n, int month) => switch (month) {
    1 => l10n.scheduleMonthJanuary,
    2 => l10n.scheduleMonthFebruary,
    3 => l10n.scheduleMonthMarch,
    4 => l10n.scheduleMonthApril,
    5 => l10n.scheduleMonthMay,
    6 => l10n.scheduleMonthJune,
    7 => l10n.scheduleMonthJuly,
    8 => l10n.scheduleMonthAugust,
    9 => l10n.scheduleMonthSeptember,
    10 => l10n.scheduleMonthOctober,
    11 => l10n.scheduleMonthNovember,
    _ => l10n.scheduleMonthDecember,
  };

  static String shortMonthName(AppLocalizations l10n, int month) =>
      switch (month) {
        1 => l10n.scheduleMonthShortJan,
        2 => l10n.scheduleMonthShortFeb,
        3 => l10n.scheduleMonthShortMar,
        4 => l10n.scheduleMonthShortApr,
        5 => l10n.scheduleMonthShortMay,
        6 => l10n.scheduleMonthShortJun,
        7 => l10n.scheduleMonthShortJul,
        8 => l10n.scheduleMonthShortAug,
        9 => l10n.scheduleMonthShortSep,
        10 => l10n.scheduleMonthShortOct,
        11 => l10n.scheduleMonthShortNov,
        _ => l10n.scheduleMonthShortDec,
      };

  static List<String> shortWeekdays(AppLocalizations l10n) => [
    l10n.scheduleWeekdayShortSun,
    l10n.scheduleWeekdayShortMon,
    l10n.scheduleWeekdayShortTue,
    l10n.scheduleWeekdayShortWed,
    l10n.scheduleWeekdayShortThu,
    l10n.scheduleWeekdayShortFri,
    l10n.scheduleWeekdayShortSat,
  ];

  static String fullWeekday(AppLocalizations l10n, int dartWeekday) {
    // DateTime.weekday: 1 (Mon) .. 7 (Sun)
    return switch (dartWeekday) {
      DateTime.sunday => l10n.scheduleWeekdayFullSun,
      DateTime.monday => l10n.scheduleWeekdayFullMon,
      DateTime.tuesday => l10n.scheduleWeekdayFullTue,
      DateTime.wednesday => l10n.scheduleWeekdayFullWed,
      DateTime.thursday => l10n.scheduleWeekdayFullThu,
      DateTime.friday => l10n.scheduleWeekdayFullFri,
      _ => l10n.scheduleWeekdayFullSat,
    };
  }

  static List<DateTime> weekDaysFor(DateTime anchorDate) {
    final normalized = DateTime(
      anchorDate.year,
      anchorDate.month,
      anchorDate.day,
    );
    final sundayOffset = normalized.weekday % 7;
    final sunday = normalized.subtract(Duration(days: sundayOffset));
    return List.generate(7, (i) => sunday.add(Duration(days: i)));
  }

  static String formatMonthYear(AppLocalizations l10n, DateTime date) {
    return '${monthName(l10n, date.month)} ${date.year}';
  }

  static String formatWeekRange(
    AppLocalizations l10n,
    DateTime anchorDate, {
    bool includeYear = false,
  }) {
    final days = weekDaysFor(anchorDate);
    final start = days.first;
    final end = days.last;
    if (start.month == end.month) {
      final base =
          '${start.day}–${end.day} ${shortMonthName(l10n, end.month)}';
      return includeYear ? '$base ${end.year}' : base;
    }
    final base =
        '${start.day} ${shortMonthName(l10n, start.month)} – ${end.day} ${shortMonthName(l10n, end.month)}';
    return includeYear ? '$base ${end.year}' : base;
  }

  static String formatDayWithMonth(
    AppLocalizations l10n,
    DateTime date, {
    bool includeYear = false,
  }) {
    final base = '${date.day} ${monthName(l10n, date.month)}';
    return includeYear ? '$base, ${date.year}' : base;
  }

  static String formatShortDayMonth(AppLocalizations l10n, DateTime date) {
    return '${date.day} ${shortMonthName(l10n, date.month)}';
  }

  static String formatTime(String rawIsoOrTime, {DateTime? parsed}) {
    if (parsed != null) {
      final hh = parsed.hour.toString().padLeft(2, '0');
      final mm = parsed.minute.toString().padLeft(2, '0');
      return '$hh:$mm';
    }
    final tIndex = rawIsoOrTime.indexOf('T');
    if (tIndex != -1 && rawIsoOrTime.length >= tIndex + 6) {
      return rawIsoOrTime.substring(tIndex + 1, tIndex + 6);
    }
    return rawIsoOrTime;
  }

  static String formatPeriodHeading(
    AppLocalizations l10n, {
    required ScheduleViewMode viewMode,
    required DateTime selectedDate,
    required DateTime focusedMonth,
  }) {
    return switch (viewMode) {
      ScheduleViewMode.month => formatMonthYear(l10n, focusedMonth),
      ScheduleViewMode.week => formatWeekRange(
        l10n,
        selectedDate,
        includeYear: true,
      ),
      ScheduleViewMode.day => formatDayWithMonth(
        l10n,
        selectedDate,
        includeYear: true,
      ),
    };
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
