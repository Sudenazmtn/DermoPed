import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'class_score.dart';
import 'quality_report.dart';

part 'scan_result.freezed.dart';

/// Bir taramanın tüm sonucu.
@freezed
abstract class ScanResult with _$ScanResult {
  const factory ScanResult({
    required Uint8List imageBytes,
    required List<ClassScore> top3,
    required QualityReport quality,
    required DateTime time,

    /// Grad-CAM ısı haritası (PNG). Sunucu göndermezse null.
    Uint8List? heatmap,

    /// Mock moddan gelen örnek sonuç; arayüzde "örnek veri" etiketi gösterilir.
    @Default(false) bool isSample,
  }) = _ScanResult;

  const ScanResult._();

  ClassScore get best => top3.first;

  /// Gerçek sonuçta ısı haritası yalnızca sunucu gönderdiyse gösterilir;
  /// mock modda örnek gradyan çizilir.
  bool get hasHeatmap => heatmap != null || isSample;
}
