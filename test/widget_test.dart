import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:camera/camera.dart';
import 'package:dermo_ped/features/auth/cubit/login_cubit.dart';
import 'package:dermo_ped/features/capture/cubit/capture_state.dart';
import 'package:dermo_ped/features/history/cubit/history_cubit.dart';
import 'package:dermo_ped/product/data/conditions.dart';
import 'package:dermo_ped/product/init/localization/locale_keys.g.dart';
import 'package:dermo_ped/product/models/class_score.dart';
import 'package:dermo_ped/product/models/history_entry.dart';
import 'package:dermo_ped/product/models/quality_report.dart';
import 'package:dermo_ped/product/models/scan_result.dart';
import 'package:dermo_ped/product/services/api_service.dart';
import 'package:dermo_ped/product/services/history_store.dart';
import 'package:dermo_ped/product/utils/constants/app_constants.dart';
import 'package:dermo_ped/product/utils/enums/history_filter.dart';
import 'package:dermo_ped/product/utils/error/api_exception.dart';
import 'package:dermo_ped/product/utils/error/error_message_mapper.dart';
import 'package:dermo_ped/product/utils/image/frame_cropper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

ScanResult _scan({bool sharp = true, DateTime? time}) => ScanResult(
  imageBytes: Uint8List(4),
  top3: const [ClassScore(key: 'chickenpox', prob: 0.7)],
  quality: QualityReport(sharpnessOk: sharp),
  time: time ?? DateTime(2026, 11, 16),
);

final class _MemoryStore implements HistoryStore {
  List<HistoryEntry> entries = const [];
  bool fails = false;
  bool failsToLoad = false;

  @override
  bool get reportsErrors => false;

  @override
  String get place => '${identityHashCode(this)}';

  @override
  Future<List<HistoryEntry>> load() async {
    if (failsToLoad) throw StateError('okunamadı');
    return entries;
  }

  @override
  Future<void> clear() => save(const []);

  @override
  Future<void> save(List<HistoryEntry> entries) async {
    if (fails) throw StateError('yazılamadı');
    this.entries = entries;
  }
}

void main() {
  test('9 DermoPed sınıfının hepsi tanımlı', () {
    expect(allConditions.length, AppConstants.conditionCount);
    expect(
      conditionOf('chickenpox').nameKey,
      LocaleKeys.condition_chickenpoxName,
    );
    expect(conditionOf('bilinmeyen').nameKey, isEmpty);
    expect(conditionOf('bilinmeyen').key, 'bilinmeyen');
  });

  test('her sınıfın model istatistiği var (hasta, görüntü, F1)', () {
    expect(modelStats.keys.toSet(), {for (final c in allConditions) c.key});
    for (final stats in modelStats.values) {
      expect(stats.length, AppConstants.statPlaceholders.length);
    }
  });

  test('kalite önceliği: netlik → parlaklık → kontrast', () {
    const q = QualityReport(
      brightnessOk: false,
      sharpnessOk: false,
      contrastOk: false,
    );
    expect(q.badgeKey, LocaleKeys.quality_badgeBlurry);
    expect(q.issueKey, LocaleKeys.quality_issueBlurry);
    const dark = QualityReport(brightnessOk: false, contrastOk: false);
    expect(dark.badgeKey, LocaleKeys.quality_badgeLight);
    expect(const QualityReport().allOk, isTrue);
    expect(const ClassScore(key: 'x', prob: 0.724).percent, '72%');
  });

  test('sunucu cevabı ayrıştırılır ve olasılığa göre sıralanır', () {
    final r = ApiService.parse(Uint8List(1), {
      'top3': [
        {'class': 'scabies', 'prob': 0.1},
        {'class': 'chickenpox', 'prob': 0.8},
      ],
      'quality': {'sharpness_ok': false},
    }, DateTime(2026));
    expect(r.best.key, 'chickenpox');
    expect(r.quality.sharpnessOk, isFalse);
    expect(r.quality.brightnessOk, isTrue);
    expect(r.heatmap, isNull);
    expect(r.isSample, isFalse);
    expect(r.hasHeatmap, isFalse);
    expect(r.isUncertain, isFalse);
    expect(r.isAverage, isFalse);
  });

  test('çoklu fotoğraf ve "emin değil" bilgisi sunucudan okunur', () {
    final r = ApiService.parse(Uint8List(1), {
      'top3': [
        {'class': 'scabies', 'prob': 0.3},
      ],
      'uncertain': true,
      'photo_count': 3,
    }, DateTime(2026));
    expect(r.isUncertain, isTrue);
    expect(r.photoCount, 3);
    expect(r.isAverage, isTrue);
  });

  test('en fazla maxPhotos fotoğraf eklenebilir', () {
    const empty = CaptureState();
    expect(empty.hasPhotos, isFalse);
    expect(empty.canAddPhoto, isTrue);
    final full = empty.copyWith(
      photos: List.generate(AppConstants.maxPhotos, Uint8List.new),
    );
    expect(full.hasPhotos, isTrue);
    expect(full.canAddPhoto, isFalse);
  });

  test('boş top3 FormatException fırlatır', () {
    expect(
      () => ApiService.parse(Uint8List(1), {'top3': []}, DateTime(2026)),
      throwsFormatException,
    );
  });

  test('hata anahtarları ham exception taşımaz', () {
    expect(
      ErrorMessageMapper.keyFor(TimeoutException('x')),
      LocaleKeys.errors_timeout,
    );
    expect(
      ErrorMessageMapper.keyFor(http.ClientException('socket')),
      LocaleKeys.errors_network,
    );
    expect(
      ErrorMessageMapper.keyFor(const ApiException(500)),
      LocaleKeys.errors_server,
    );
    expect(
      ErrorMessageMapper.keyFor(CameraException('CameraAccessDenied', null)),
      LocaleKeys.errors_permission,
    );
    expect(
      ErrorMessageMapper.keyFor(CameraException('cameraNotFound', null)),
      LocaleKeys.errors_noCamera,
    );
    expect(
      ErrorMessageMapper.keyFor(Exception('gizli')),
      LocaleKeys.errors_unknown,
    );
  });

  test('geçmiş: tamamlanmayan kayıt, tamamlama ve kaydetme', () {
    final cubit = HistoryCubit();
    final bad = _scan(sharp: false);
    cubit.add(bad, completed: false);
    expect(cubit.state.entryOf(bad)!.completed, isFalse);
    cubit.complete(bad);
    expect(cubit.state.entryOf(bad)!.completed, isTrue);
    expect(cubit.state.isSaved(bad), isFalse);
    cubit.toggleSaved(bad);
    expect(cubit.state.isSaved(bad), isTrue);
    expect(cubit.state.items.length, 1);
  });

  test('çerçeve fotoğrafın ortasındaki doğru kareye denk gelir', () {
    // Dikey fotoğraf, 300x400 önizleme: ölçek 0,5 -> 200 px çerçeve 400 px.
    final rect = FrameCropper.cropRect(
      image: const Size(600, 800),
      viewport: const Size(300, 400),
      frame: 200,
    );
    expect(rect, const Rect.fromLTWH(100, 200, 400, 400));
    // Çerçeve fotoğraftan büyükse fotoğrafın içinde kalır.
    final small = FrameCropper.cropRect(
      image: const Size(100, 100),
      viewport: const Size(100, 100),
      frame: 200,
    );
    expect(small, const Rect.fromLTWH(0, 0, 100, 100));
  });

  test('giriş değişince geçmiş karışmaz', () async {
    final first = _MemoryStore();
    final second = _MemoryStore();
    final cubit = HistoryCubit();
    await cubit.open(first);
    cubit.add(_scan(), completed: true);
    await cubit.open(second);
    expect(cubit.state.items, isEmpty);
    expect(first.entries.length, 1);
    await cubit.open(first);
    expect(cubit.state.items.length, 1);
  });

  test('geçmiş başka depoya taşınır; hata olursa eskisi korunur', () async {
    final device = _MemoryStore();
    final account = _MemoryStore()..fails = true;
    final cubit = HistoryCubit();
    await cubit.open(device);
    cubit.add(_scan(), completed: true);
    await expectLater(cubit.moveTo(account), throwsStateError);
    expect(device.entries.length, 1);

    account.fails = false;
    await cubit.moveTo(account);
    expect(account.entries.length, 1);
    expect(device.entries, isEmpty);
    expect(cubit.state.items.length, 1);
  });

  test('yüklenememiş geçmiş de taşınır, eski depoda kalmaz', () async {
    final account = _MemoryStore();
    final device = _MemoryStore();
    final cubit = HistoryCubit();
    await cubit.open(account);
    cubit.add(_scan(), completed: true);
    await cubit.open(null);

    account.failsToLoad = true;
    await cubit.open(account);
    expect(cubit.state.items, isEmpty);
    await expectLater(cubit.moveTo(device), throwsStateError);
    expect(account.entries.length, 1);

    account.failsToLoad = false;
    await cubit.moveTo(device);
    expect(device.entries.length, 1);
    expect(account.entries, isEmpty);
  });

  test('aynı yere yeniden taşıma geçmişi silmez', () async {
    final device = _MemoryStore();
    final cubit = HistoryCubit();
    await cubit.open(device);
    cubit.add(_scan(), completed: true);
    await cubit.moveTo(device);
    expect(device.entries.length, 1);
    expect(cubit.state.items.length, 1);
  });

  test('giriş formu denetimi', () {
    expect(LoginCubit.emailProblem('a@b.com'), isNull);
    for (final bad in ['', 'a', '@b.com', 'a@b', 'a@.com', 'a@b.']) {
      expect(LoginCubit.emailProblem(bad), LocaleKeys.errors_email);
    }
    expect(LoginCubit.signInProblem(''), LocaleKeys.errors_passwordEmpty);
    expect(
      LoginCubit.registerProblem('', '12345678', consent: true),
      LocaleKeys.errors_nameEmpty,
    );
    expect(
      LoginCubit.registerProblem('Ada', '1234567', consent: true),
      LocaleKeys.errors_weakPassword,
    );
    expect(
      LoginCubit.registerProblem('Ada', '12345678', consent: false),
      LocaleKeys.errors_consent,
    );
    expect(
      LoginCubit.registerProblem('Ada', '12345678', consent: true),
      isNull,
    );
  });

  test('Firebase hataları anlaşılır mesaja çevrilir', () {
    String keyOf(String code) => ErrorMessageMapper.keyFor(
      FirebaseException(plugin: 'test', code: code),
    );
    expect(keyOf('invalid-credential'), LocaleKeys.errors_credentials);
    expect(keyOf('email-already-in-use'), LocaleKeys.errors_emailInUse);
    expect(keyOf(AppConstants.networkErrorCode), LocaleKeys.errors_network);
    expect(keyOf('permission-denied'), LocaleKeys.errors_cloud);
  });

  test('geçmiş filtreleri', () {
    final cubit = HistoryCubit();
    final now = DateTime(2026, 11, 16);
    final recent = _scan(time: now);
    final old = _scan(time: DateTime(2026, 10, 1));
    cubit
      ..add(old, completed: true)
      ..add(recent, completed: true)
      ..toggleSaved(old);

    expect(cubit.state.filtered(now: now).length, 2);
    expect(cubit.state.entriesFor(HistoryFilter.week, now: now).length, 1);
    expect(cubit.state.entriesFor(HistoryFilter.saved, now: now).length, 1);
    cubit.setFilter(HistoryFilter.week);
    expect(cubit.state.filtered(now: now).single.result, same(recent));
    cubit.setFilter(HistoryFilter.saved);
    expect(cubit.state.filtered(now: now).single.result, same(old));
    expect(cubit.state.emptyKey, LocaleKeys.history_emptySaved);
  });
}
