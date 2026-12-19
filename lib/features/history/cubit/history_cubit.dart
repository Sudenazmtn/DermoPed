import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/models/history_entry.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/services/history_storage_service.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/enums/history_filter.dart';
import 'history_state.dart';

/// Geçmiş taramalar; uygulama boyunca yaşar (DI'da global).
/// [storage] verilirse her değişiklik cihaza yazılır; verilmezse (testler)
/// yalnızca bellekte tutulur. Disk hatası loglanır, bellekteki geçmiş
/// çalışmaya devam eder.
final class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({this._storage}) : super(const HistoryState());

  final HistoryStorageService? _storage;

  /// Yazmalar sırayla yapılır; bir önceki bitmeden sonraki başlamaz.
  Future<void> _lastWrite = Future<void>.value();

  /// Son diske yazmanın bitişi (testlerde beklemek için).
  @visibleForTesting
  Future<void> get pendingWrite => _lastWrite;

  /// Cihazdaki geçmişi yükler; uygulama açılırken bir kez çağrılır.
  Future<void> load() async {
    final storage = _storage;
    if (storage == null) return;
    try {
      final saved = await storage.load();
      if (isClosed) return;
      final known = {for (final e in state.items) e.id};
      emit(
        state.copyWith(
          items: [
            ...state.items,
            for (final e in saved)
              if (!known.contains(e.id)) e,
          ],
        ),
      );
    } on Object catch (e, st) {
      debugPrint('HistoryCubit.load: $e\n$st');
    }
  }

  /// Yeni taramayı en başa ekler. Kalite uygunsa sonuç hemen gösterildiği
  /// için `completed: true` verilir.
  void add(ScanResult result, {required bool completed}) {
    _setItems(
      _limited([
        HistoryEntry(
          id: HistoryEntry.idOf(result),
          result: result,
          completed: completed,
        ),
        ...state.items,
      ]),
    );
  }

  /// Kalite uyarısına rağmen sonucu görülen taramayı tamamlandı yapar.
  void complete(ScanResult result) =>
      _update(result, (e) => e.copyWith(completed: true));

  void toggleSaved(ScanResult result) =>
      _update(result, (e) => e.copyWith(saved: !e.saved));

  void setFilter(HistoryFilter filter) => emit(state.copyWith(filter: filter));

  /// Taramayı fotoğrafıyla birlikte siler.
  void remove(ScanResult result) => _setItems([
    for (final e in state.items)
      if (!identical(e.result, result)) e,
  ]);

  /// Bütün geçmişi siler.
  void clear() => _setItems(const []);

  void _update(ScanResult result, HistoryEntry Function(HistoryEntry) change) {
    _setItems([
      for (final e in state.items)
        if (identical(e.result, result)) change(e) else e,
    ]);
  }

  void _setItems(List<HistoryEntry> items) {
    emit(state.copyWith(items: items));
    _persist(items);
  }

  void _persist(List<HistoryEntry> items) {
    final storage = _storage;
    if (storage == null) return;
    _lastWrite = _lastWrite.then((_) async {
      try {
        await storage.save(items);
      } on Object catch (e, st) {
        debugPrint('HistoryCubit.save: $e\n$st');
      }
    });
  }

  /// Sınır aşılırsa kaydedilmemiş en eski taramayı atar; yeni eklenen
  /// (ilk eleman) hiçbir zaman atılmaz. Hepsi kaydedilmişse en eskisi gider.
  static List<HistoryEntry> _limited(List<HistoryEntry> items) {
    final list = [...items];
    while (list.length > AppConstants.historyLimit) {
      final i = list.lastIndexWhere((e) => !e.saved);
      list.removeAt(i > 0 ? i : list.length - 1);
    }
    return list;
  }
}
