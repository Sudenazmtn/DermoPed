import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';

/// Geçmiş listesindeki tarih ve saat metinleri.
class ScanDateFormat {
  ScanDateFormat._();

  static const List<String> _monthKeys = [
    LocaleKeys.common_monthJan,
    LocaleKeys.common_monthFeb,
    LocaleKeys.common_monthMar,
    LocaleKeys.common_monthApr,
    LocaleKeys.common_monthMay,
    LocaleKeys.common_monthJun,
    LocaleKeys.common_monthJul,
    LocaleKeys.common_monthAug,
    LocaleKeys.common_monthSep,
    LocaleKeys.common_monthOct,
    LocaleKeys.common_monthNov,
    LocaleKeys.common_monthDec,
  ];

  static const int _twoDigits = 2;
  static const String _pad = '0';

  /// "Bugün", "Dün" ya da "12 Eki".
  static String day(DateTime t, {DateTime? now}) {
    final today = DateUtils.dateOnly(now ?? DateTime.now());
    final diff = today.difference(DateUtils.dateOnly(t)).inDays;
    if (diff == 0) return LocaleKeys.history_today.tr();
    if (diff == 1) return LocaleKeys.history_yesterday.tr();
    return '${t.day} ${_monthKeys[t.month - 1].tr()}';
  }

  /// "14:05".
  static String clock(DateTime t) => '${_two(t.hour)}:${_two(t.minute)}';

  static String _two(int n) => n.toString().padLeft(_twoDigits, _pad);
}
