import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/models/history_entry.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/enums/history_filter.dart';

part 'history_state.freezed.dart';

@freezed
abstract class HistoryState with _$HistoryState {
  const factory HistoryState({
    @Default([]) List<HistoryEntry> items,
    @Default(HistoryFilter.all) HistoryFilter filter,
  }) = _HistoryState;

  const HistoryState._();

  List<HistoryEntry> filtered({DateTime? now}) {
    final ref = now ?? DateTime.now();
    return switch (filter) {
      HistoryFilter.all => items,
      HistoryFilter.week => [
        for (final e in items)
          if (ref.difference(e.result.time).inDays < AppConstants.weekDays) e,
      ],
      HistoryFilter.saved => [
        for (final e in items)
          if (e.saved) e,
      ],
    };
  }

  HistoryEntry? entryOf(ScanResult result) {
    for (final e in items) {
      if (identical(e.result, result)) return e;
    }
    return null;
  }

  bool isSaved(ScanResult result) => entryOf(result)?.saved ?? false;

  /// Boş liste mesajının anahtarı: hiç tarama yoksa ya da filtre boş döndüyse.
  String get emptyKey {
    if (items.isEmpty) return LocaleKeys.history_empty;
    return switch (filter) {
      HistoryFilter.saved => LocaleKeys.history_emptySaved,
      HistoryFilter.week => LocaleKeys.history_emptyWeek,
      HistoryFilter.all => LocaleKeys.history_empty,
    };
  }
}
