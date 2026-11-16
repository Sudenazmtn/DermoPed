import 'dart:async';
import 'dart:typed_data';

import 'package:dermo_ped/features/history/cubit/history_cubit.dart';
import 'package:dermo_ped/product/data/conditions.dart';
import 'package:dermo_ped/product/init/localization/locale_keys.g.dart';
import 'package:dermo_ped/product/models/class_score.dart';
import 'package:dermo_ped/product/models/quality_report.dart';
import 'package:dermo_ped/product/models/scan_result.dart';
import 'package:dermo_ped/product/services/api_service.dart';
import 'package:dermo_ped/product/utils/constants/app_constants.dart';
import 'package:dermo_ped/product/utils/enums/history_filter.dart';
import 'package:dermo_ped/product/utils/error/api_exception.dart';
import 'package:dermo_ped/product/utils/error/error_message_mapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

ScanResult _scan({bool sharp = true, DateTime? time}) => ScanResult(
  imageBytes: Uint8List(4),
  top3: const [ClassScore(key: 'chickenpox', prob: 0.7)],
  quality: QualityReport(sharpnessOk: sharp),
  time: time ?? DateTime(2026, 11, 16),
);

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
    cubit.setFilter(HistoryFilter.week);
    expect(cubit.state.filtered(now: now).single.result, same(recent));
    cubit.setFilter(HistoryFilter.saved);
    expect(cubit.state.filtered(now: now).single.result, same(old));
    expect(cubit.state.emptyKey, LocaleKeys.history_emptySaved);
  });
}
