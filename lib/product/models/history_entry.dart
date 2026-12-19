import 'package:freezed_annotation/freezed_annotation.dart';

import 'scan_result.dart';

part 'history_entry.freezed.dart';

/// Geçmişteki bir tarama. Kalite düşük çıkıp sonucu görülmeyen tarama
/// `completed: false` olarak tutulur ("Tamamlanmadı").
/// [id] kaydı diskteki dosyalarıyla eşleştirir.
@freezed
abstract class HistoryEntry with _$HistoryEntry {
  const factory HistoryEntry({
    required String id,
    required ScanResult result,
    @Default(false) bool completed,
    @Default(false) bool saved,
  }) = _HistoryEntry;

  /// Tarama zamanından türetilen kimlik.
  static String idOf(ScanResult result) =>
      '${result.time.microsecondsSinceEpoch}';
}
