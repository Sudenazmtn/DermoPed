import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/class_score.dart';
import '../models/history_entry.dart';
import '../models/quality_report.dart';
import '../models/scan_result.dart';
import '../utils/constants/app_constants.dart';
import '../utils/constants/app_durations.dart';
import '../utils/error/cloud_call.dart';
import '../utils/image/image_shrinker.dart';
import 'history_store.dart';

/// Geçmişi kullanıcının hesabında saklar: Firestore `users/{uid}/scans/{id}`.
/// Yalnızca onay veren kullanıcıda kullanılır. Her taramanın fotoğrafları ve
/// ısı haritası, belge sınırına (1 MiB) sığacak kadar küçültülerek yazılır.
class CloudHistoryStore implements HistoryStore {
  CloudHistoryStore({required String uid})
    : _scans = FirebaseFirestore.instance
          .collection(AppConstants.usersCollection)
          .doc(uid)
          .collection(AppConstants.scansCollection);

  final CollectionReference<Map<String, dynamic>> _scans;

  /// Hesapta olduğu bilinen kayıtlar; yalnızca değişenler yazılır.
  final Map<String, HistoryEntry> _known = {};

  static const String _kTime = 'time';
  static const String _kTop3 = 'top3';
  static const String _kQuality = 'quality';
  static const String _kSample = 'isSample';
  static const String _kUncertain = 'isUncertain';
  static const String _kPhotoCount = 'photoCount';
  static const String _kCompleted = 'completed';
  static const String _kSaved = 'saved';
  static const String _kImage = 'image';
  static const String _kExtraImages = 'extraImages';
  static const String _kHeatmap = 'heatmap';

  @override
  bool get reportsErrors => true;

  @override
  String get place => _scans.path;

  @override
  Future<List<HistoryEntry>> load() async {
    final snapshot = await _scans
        .orderBy(_kTime, descending: true)
        .limit(AppConstants.historyLimit)
        .get()
        .orNetworkError();
    final entries = <HistoryEntry>[];
    for (final doc in snapshot.docs) {
      try {
        entries.add(_decode(doc.id, doc.data()));
      } on Object catch (e) {
        debugPrint('CloudHistoryStore.load: ${doc.id} atlandı: $e');
      }
    }
    _known
      ..clear()
      ..addEntries([for (final e in entries) MapEntry(e.id, e)]);
    return entries;
  }

  @override
  Future<void> save(List<HistoryEntry> entries) async {
    final keep = {for (final e in entries) e.id};
    await Future.wait([
      for (final e in entries)
        if (_known[e.id] == null)
          _write(e, () async => _scans.doc(e.id).set(await _encode(e)))
        else if (!_sameFlags(_known[e.id]!, e))
          _write(
            e,
            () => _scans.doc(e.id).update({
              _kCompleted: e.completed,
              _kSaved: e.saved,
            }),
          ),
      for (final id in _known.keys.toList())
        if (!keep.contains(id)) _delete(id),
    ]);
  }

  /// Listeyi sunucudan okur: geçmiş bu oturumda yüklenememiş olsa bile hesapta
  /// fotoğraf kalmaz. İnternet yoksa hata verir, hiçbir şey silinmiş sayılmaz.
  @override
  Future<void> clear() async {
    final snapshot = await _scans
        .get(const GetOptions(source: Source.server))
        .orNetworkError();
    await Future.wait([for (final doc in snapshot.docs) doc.reference.delete()])
        .orNetworkError();
    _known.clear();
  }

  bool _sameFlags(HistoryEntry a, HistoryEntry b) =>
      a.completed == b.completed && a.saved == b.saved;

  /// Reddedilen yazma geri alınır ki sonraki `save` yeniden denesin.
  Future<void> _write(HistoryEntry e, Future<void> Function() write) async {
    final before = _known[e.id];
    _known[e.id] = e;
    try {
      await _queued(write());
    } on Object {
      if (before == null) {
        _known.remove(e.id);
      } else {
        _known[e.id] = before;
      }
      rethrow;
    }
  }

  Future<void> _delete(String id) async {
    final before = _known.remove(id);
    try {
      await _queued(_scans.doc(id).delete());
    } on Object {
      if (before != null) _known[id] = before;
      rethrow;
    }
  }

  /// İnternet yokken Firestore yazmayı sıraya alır ve bağlantı gelince
  /// gönderir; bu yüzden süre dolması hata sayılmaz.
  Future<void> _queued(Future<void> write) => write.timeout(
    AppDurations.cloudTimeout,
    onTimeout: () => debugPrint('CloudHistoryStore: yazma sırada bekliyor'),
  );

  Future<Map<String, Object?>> _encode(HistoryEntry e) async {
    final r = e.result;
    final heatmap = r.heatmap;
    return {
      _kTime: Timestamp.fromDate(r.time),
      _kTop3: [for (final s in r.top3) s.toJson()],
      _kQuality: r.quality.toJson(),
      _kSample: r.isSample,
      _kUncertain: r.isUncertain,
      _kPhotoCount: r.photoCount,
      _kCompleted: e.completed,
      _kSaved: e.saved,
      _kImage: Blob(
        await ImageShrinker.fit(r.imageBytes, AppConstants.cloudImageMaxBytes),
      ),
      _kExtraImages: [
        for (final photo in r.extraImages)
          Blob(await ImageShrinker.fit(photo, AppConstants.cloudImageMaxBytes)),
      ],
      if (heatmap != null)
        _kHeatmap: Blob(
          await ImageShrinker.fit(heatmap, AppConstants.cloudHeatmapMaxBytes),
        ),
    };
  }

  HistoryEntry _decode(String id, Map<String, dynamic> data) => HistoryEntry(
    id: id,
    result: ScanResult(
      imageBytes: (data[_kImage] as Blob).bytes,
      top3: [
        for (final s in data[_kTop3] as List)
          ClassScore.fromJson(Map<String, dynamic>.from(s as Map)),
      ],
      quality: QualityReport.fromJson(
        Map<String, dynamic>.from(data[_kQuality] as Map),
      ),
      // Kimlik tarama zamanıdır (HistoryEntry.idOf); kesinlik kaybolmaz.
      time: DateTime.fromMicrosecondsSinceEpoch(int.parse(id)),
      heatmap: (data[_kHeatmap] as Blob?)?.bytes,
      isSample: data[_kSample] == true,
      isUncertain: data[_kUncertain] == true,
      photoCount: (data[_kPhotoCount] as num?)?.toInt() ?? 1,
      extraImages: [
        for (final photo in data[_kExtraImages] as List? ?? const [])
          (photo as Blob).bytes,
      ],
    ),
    completed: data[_kCompleted] == true,
    saved: data[_kSaved] == true,
  );
}
