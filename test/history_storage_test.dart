import 'dart:io';
import 'dart:typed_data';

import 'package:dermo_ped/features/history/cubit/history_cubit.dart';
import 'package:dermo_ped/product/models/class_score.dart';
import 'package:dermo_ped/product/models/history_entry.dart';
import 'package:dermo_ped/product/models/quality_report.dart';
import 'package:dermo_ped/product/models/scan_result.dart';
import 'package:dermo_ped/product/services/history_storage_service.dart';
import 'package:dermo_ped/product/utils/constants/app_constants.dart';
import 'package:flutter_test/flutter_test.dart';

ScanResult _scan(int minute, {Uint8List? heatmap, bool sample = false}) =>
    ScanResult(
      imageBytes: Uint8List.fromList([minute, 1, 2, 3]),
      top3: const [
        ClassScore(key: 'chickenpox', prob: 0.7),
        ClassScore(key: 'scabies', prob: 0.2),
      ],
      quality: const QualityReport(sharpnessOk: false),
      time: DateTime(2026, 12, 14, 10, minute),
      heatmap: heatmap,
      isSample: sample,
      isUncertain: sample,
      photoCount: sample ? 3 : 1,
      extraImages: [
        if (sample) ...[
          Uint8List.fromList([minute, 4]),
          Uint8List.fromList([minute, 5]),
        ],
      ],
    );

HistoryEntry _entry(ScanResult r, {bool saved = false}) => HistoryEntry(
  id: HistoryEntry.idOf(r),
  result: r,
  completed: true,
  saved: saved,
);

void main() {
  late Directory dir;
  late HistoryStorageService storage;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('dermoped_history_');
    storage = HistoryStorageService(directory: () async => dir);
  });

  tearDown(() => dir.deleteSync(recursive: true));

  List<String> files() =>
      [for (final f in dir.listSync()) f.uri.pathSegments.last]..sort();

  test('kaydedilen geçmiş aynen geri okunur', () async {
    final withHeat = _entry(
      _scan(1, heatmap: Uint8List.fromList([9, 9]), sample: true),
      saved: true,
    );
    final plain = _entry(_scan(2));
    await storage.save([withHeat, plain]);

    final loaded = await HistoryStorageService(directory: () async => dir)
        .load();
    expect(loaded, [withHeat, plain]);
  });

  test('bozuk history.json çökmez, boş liste döner', () async {
    File('${dir.path}/history.json').writeAsStringSync('{bozuk');
    expect(await storage.load(), isEmpty);
  });

  test('fotoğrafı eksik kayıt atlanır', () async {
    final a = _entry(_scan(1));
    final b = _entry(_scan(2));
    await storage.save([a, b]);
    File('${dir.path}/${a.id}_image.jpg').deleteSync();

    expect(await storage.load(), [b]);
  });

  test('listeden çıkan kaydın dosyaları silinir', () async {
    final a = _entry(
      _scan(1, heatmap: Uint8List.fromList([5]), sample: true),
    );
    final b = _entry(_scan(2));
    await storage.save([a, b]);
    await storage.save([b]);

    expect(files(), ['${b.id}_image.jpg', 'history.json']);
  });

  test('cubit değişiklikleri yeniden açılışta korunur', () async {
    final cubit = HistoryCubit(storage: storage);
    final keep = _scan(1);
    final drop = _scan(2);
    cubit
      ..add(keep, completed: false)
      ..add(drop, completed: true)
      ..complete(keep)
      ..toggleSaved(keep)
      ..remove(drop);
    await cubit.pendingWrite;

    final reopened = HistoryCubit(storage: storage);
    await reopened.load();
    final entry = reopened.state.items.single;
    expect(entry.result, keep);
    expect(entry.completed, isTrue);
    expect(entry.saved, isTrue);

    reopened.clear();
    await reopened.pendingWrite;
    expect(await storage.load(), isEmpty);
    expect(files(), ['history.json']);
  });

  test('sınır aşılınca kaydedilmemiş en eski tarama atılır', () {
    final cubit = HistoryCubit();
    final oldestSaved = _scan(0);
    final oldestUnsaved = _scan(1);
    cubit
      ..add(oldestSaved, completed: true)
      ..toggleSaved(oldestSaved)
      ..add(oldestUnsaved, completed: true);
    for (var i = 2; i <= AppConstants.historyLimit; i++) {
      cubit.add(_scan(i), completed: true);
    }

    final items = cubit.state.items;
    expect(items.length, AppConstants.historyLimit);
    expect(cubit.state.entryOf(oldestSaved), isNotNull);
    expect(cubit.state.entryOf(oldestUnsaved), isNull);
  });
}
