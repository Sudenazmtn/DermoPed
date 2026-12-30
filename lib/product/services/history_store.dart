import '../models/history_entry.dart';

/// Geçmişin saklandığı yer: cihaz ya da kullanıcının hesabı.
abstract interface class HistoryStore {
  /// Hata kullanıcıya gösterilsin mi. Cihaz deposunda yalnızca loglanır.
  bool get reportsErrors;

  /// Deponun yeri; aynı yeri gösteren iki deponun değeri eşittir.
  String get place;

  Future<List<HistoryEntry>> load();

  /// Depoyu verilen listeyle aynı hale getirir (ekler, günceller, siler).
  Future<void> save(List<HistoryEntry> entries);

  /// Depodaki her şeyi siler; bu oturumda yüklenmemiş kayıtlar dahil.
  /// Silindiği doğrulanamazsa hata fırlatır.
  Future<void> clear();
}
