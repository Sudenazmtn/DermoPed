import '../models/history_entry.dart';

/// Geçmişin saklandığı yer: cihaz ya da kullanıcının hesabı.
abstract interface class HistoryStore {
  /// Hata kullanıcıya gösterilsin mi. Cihaz deposunda yalnızca loglanır.
  bool get reportsErrors;

  Future<List<HistoryEntry>> load();

  /// Depoyu verilen listeyle aynı hale getirir (ekler, günceller, siler).
  Future<void> save(List<HistoryEntry> entries);
}
