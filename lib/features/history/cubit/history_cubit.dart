import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/models/history_entry.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/services/history_store.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/enums/history_filter.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'history_state.dart';

/// Geçmiş taramalar; uygulama boyunca yaşar (DI'da global).
/// Her değişiklik seçili depoya (cihaz ya da hesap) yazılır; depo yoksa
/// yalnızca bellekte tutulur. Cihaz hatası loglanır, hesap hatası ayrıca
/// Geçmiş ekranında gösterilir; bellekteki geçmiş çalışmaya devam eder.
final class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({this._storage}) : super(const HistoryState());

  HistoryStore? _storage;

  /// Yazmalar sırayla yapılır; bir önceki bitmeden sonraki başlamaz.
  Future<void> _lastWrite = Future<void>.value();

  /// Son diske yazmanın bitişi (testlerde beklemek için).
  @visibleForTesting
  Future<void> get pendingWrite => _lastWrite;

  /// Giriş / çıkışta depoyu değiştirir: ekrandaki geçmiş boşalır, yeni
  /// deponunki yüklenir.
  Future<void> open(HistoryStore? store) async {
    await _lastWrite;
    if (isClosed) return;
    _storage = store;
    emit(const HistoryState());
    await load();
  }

  /// Geçmişi [target] deposuna taşır, başarılı olursa eskisinden siler.
  /// Eski depo yeniden okunur; açılışta yüklenememiş kayıtlar da taşınır.
  /// Hata yukarı fırlar; o durumda eski depo kullanılmaya devam eder.
  Future<void> moveTo(HistoryStore? target) async {
    await _lastWrite;
    final source = _storage;
    // Önceki deneme yarıda kaldıysa geçmiş zaten oradadır; silinmesin.
    if (source?.place == target?.place) return;
    final existing = [...?await source?.load(), ...?await target?.load()];
    final known = {for (final e in state.items) e.id};
    final merged = [
      ...state.items,
      for (final e in existing)
        if (known.add(e.id)) e,
    ]..sort((a, b) => b.result.time.compareTo(a.result.time));
    final items = _limited(merged);
    await target?.save(items);
    await source?.clear();
    _storage = target;
    if (!isClosed) emit(state.copyWith(items: items, errorMessage: null));
  }

  /// Depodaki geçmişi yükler.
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
      _report(storage, e);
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
        if (!isClosed && state.errorMessage != null) {
          emit(state.copyWith(errorMessage: null));
        }
      } on Object catch (e, st) {
        debugPrint('HistoryCubit.save: $e\n$st');
        _report(storage, e);
      }
    });
  }

  void _report(HistoryStore storage, Object error) {
    if (isClosed || !storage.reportsErrors) return;
    emit(state.copyWith(errorMessage: ErrorMessageMapper.fromException(error)));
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
