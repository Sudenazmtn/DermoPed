import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/models/history_entry.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/enums/history_filter.dart';
import 'history_state.dart';

/// Geçmiş taramalar; uygulama boyunca yaşar (DI'da global).
/// Şimdilik sadece bellekte; uygulama kapanınca silinir.
/// TODO: kalıcı olması için hive veya shared_preferences ekle.
final class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(const HistoryState());

  /// Yeni taramayı en başa ekler. Kalite uygunsa sonuç hemen gösterildiği
  /// için `completed: true` verilir.
  void add(ScanResult result, {required bool completed}) {
    emit(
      state.copyWith(
        items: [
          HistoryEntry(
            id: HistoryEntry.idOf(result),
            result: result,
            completed: completed,
          ),
          ...state.items,
        ],
      ),
    );
  }

  /// Kalite uyarısına rağmen sonucu görülen taramayı tamamlandı yapar.
  void complete(ScanResult result) =>
      _update(result, (e) => e.copyWith(completed: true));

  void toggleSaved(ScanResult result) =>
      _update(result, (e) => e.copyWith(saved: !e.saved));

  void setFilter(HistoryFilter filter) => emit(state.copyWith(filter: filter));

  void _update(ScanResult result, HistoryEntry Function(HistoryEntry) change) {
    emit(
      state.copyWith(
        items: [
          for (final e in state.items)
            if (identical(e.result, result)) change(e) else e,
        ],
      ),
    );
  }
}
