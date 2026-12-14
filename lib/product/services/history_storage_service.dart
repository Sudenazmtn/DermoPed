import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../models/class_score.dart';
import '../models/history_entry.dart';
import '../models/quality_report.dart';
import '../models/scan_result.dart';
import '../utils/constants/app_constants.dart';

/// Geçmişi **yalnızca cihazda** saklar: uygulama klasöründe `history/`.
/// Her taramanın fotoğrafı (`<id>_image.jpg`) ve ısı haritası (`<id>_heat.png`)
/// ayrı dosya, geri kalan bilgiler tek bir `history.json`.
///
/// Bozuk `history.json` ya da eksik fotoğraf çökme sebebi değildir: o kayıt
/// atlanır. Klasöre erişilemezse hata yukarı fırlar (cubit yakalar).
class HistoryStorageService {
  /// Testlerde geçici klasör vermek için; verilmezse uygulama belge klasörü.
  HistoryStorageService({Future<Directory> Function()? directory})
    : _directory = directory ?? _defaultDirectory;

  final Future<Directory> Function() _directory;
  Directory? _cached;

  static const String _indexName = 'history.json';
  static const String _tempSuffix = '.tmp';
  static const String _imageSuffix = '_image.jpg';
  static const String _heatSuffix = '_heat.png';

  static const String _kEntries = 'entries';
  static const String _kId = 'id';
  static const String _kTime = 'time';
  static const String _kTop3 = 'top3';
  static const String _kQuality = 'quality';
  static const String _kSample = 'isSample';
  static const String _kHeatmap = 'hasHeatmap';
  static const String _kCompleted = 'completed';
  static const String _kSaved = 'saved';

  static Future<Directory> _defaultDirectory() async {
    final docs = await getApplicationDocumentsDirectory();
    return Directory('${docs.path}/${AppConstants.historyFolder}');
  }

  Future<Directory> _dir() async {
    final cached = _cached;
    if (cached != null) return cached;
    final dir = await _directory();
    await dir.create(recursive: true);
    return _cached = dir;
  }

  File _file(Directory dir, String name) => File('${dir.path}/$name');

  /// Kayıtlı geçmiş, kaydedildiği sırayla (yeniden eskiye).
  Future<List<HistoryEntry>> load() async {
    final dir = await _dir();
    final index = _file(dir, _indexName);
    if (!await index.exists()) return const [];

    final Object? decoded;
    try {
      decoded = jsonDecode(await index.readAsString());
    } on FormatException catch (e) {
      debugPrint('HistoryStorageService.load: bozuk $_indexName: $e');
      return const [];
    }
    final raw = decoded is Map<String, dynamic> ? decoded[_kEntries] : null;
    if (raw is! List) return const [];

    final entries = <HistoryEntry>[];
    for (final item in raw) {
      try {
        final entry = await _read(dir, item as Map<String, dynamic>);
        if (entry != null) entries.add(entry);
      } on Object catch (e) {
        debugPrint('HistoryStorageService.load: kayıt atlandı: $e');
      }
    }
    return entries;
  }

  /// Listeyi diske yazar: eksik görüntü dosyalarını ekler, `history.json`'u
  /// yeniler ve listede olmayan kayıtların dosyalarını siler.
  Future<void> save(List<HistoryEntry> entries) async {
    final dir = await _dir();
    for (final e in entries) {
      await _writeIfMissing(
        _file(dir, '${e.id}$_imageSuffix'),
        e.result.imageBytes,
      );
      final heat = e.result.heatmap;
      if (heat != null) {
        await _writeIfMissing(_file(dir, '${e.id}$_heatSuffix'), heat);
      }
    }

    final json = jsonEncode({
      _kEntries: [for (final e in entries) _toJson(e)],
    });
    final temp = _file(dir, '$_indexName$_tempSuffix');
    await temp.writeAsString(json, flush: true);
    await temp.rename(_file(dir, _indexName).path);

    await _deleteOrphans(dir, {for (final e in entries) e.id});
  }

  Map<String, Object?> _toJson(HistoryEntry e) => {
    _kId: e.id,
    _kTime: e.result.time.toIso8601String(),
    _kTop3: [for (final s in e.result.top3) s.toJson()],
    _kQuality: e.result.quality.toJson(),
    _kSample: e.result.isSample,
    _kHeatmap: e.result.heatmap != null,
    _kCompleted: e.completed,
    _kSaved: e.saved,
  };

  Future<HistoryEntry?> _read(Directory dir, Map<String, dynamic> json) async {
    final id = json[_kId] as String;
    // Kimlik dosya adına girer; yalnızca rakam kabul edilir.
    if (int.tryParse(id) == null) return null;
    final image = _file(dir, '$id$_imageSuffix');
    if (!await image.exists()) return null;
    final top3 = [
      for (final s in json[_kTop3] as List)
        ClassScore.fromJson(s as Map<String, dynamic>),
    ];
    if (top3.isEmpty) return null;

    Uint8List? heatmap;
    final heat = _file(dir, '$id$_heatSuffix');
    if (json[_kHeatmap] == true && await heat.exists()) {
      heatmap = await heat.readAsBytes();
    }
    return HistoryEntry(
      id: id,
      result: ScanResult(
        imageBytes: await image.readAsBytes(),
        top3: top3,
        quality: QualityReport.fromJson(
          json[_kQuality] as Map<String, dynamic>,
        ),
        time: DateTime.parse(json[_kTime] as String),
        heatmap: heatmap,
        isSample: json[_kSample] == true,
      ),
      completed: json[_kCompleted] == true,
      saved: json[_kSaved] == true,
    );
  }

  Future<void> _writeIfMissing(File file, Uint8List bytes) async {
    if (await file.exists()) return;
    await file.writeAsBytes(bytes, flush: true);
  }

  Future<void> _deleteOrphans(Directory dir, Set<String> keep) async {
    await for (final item in dir.list()) {
      if (item is! File) continue;
      final name = item.uri.pathSegments.last;
      final String id;
      if (name.endsWith(_imageSuffix)) {
        id = name.substring(0, name.length - _imageSuffix.length);
      } else if (name.endsWith(_heatSuffix)) {
        id = name.substring(0, name.length - _heatSuffix.length);
      } else {
        continue;
      }
      if (!keep.contains(id)) await item.delete();
    }
  }
}
