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

    /// İlk fotoğrafın ısı haritası (PNG). Sunucu göndermezse null.
    Uint8List? heatmap,

    /// Mock moddan gelen örnek sonuç; arayüzde "örnek veri" etiketi gösterilir.
    @Default(false) bool isSample,

    /// Modelin en yüksek olasılığı düşük; sonuç ekranı "emin değil" der.
    @Default(false) bool isUncertain,

    /// Sonucun kaç fotoğrafın ortalaması olduğu.
    @Default(1) int photoCount,

    /// İlk fotoğraf dışında eklenenler; eski kayıtlarda boştur.
    @Default(<Uint8List>[]) List<Uint8List> extraImages,
  }) = _ScanResult;

  const ScanResult._();

  /// Taramanın bütün fotoğrafları, ekleniş sırasıyla.
  List<Uint8List> get photos => [imageBytes, ...extraImages];

  bool get isAverage => photoCount > 1;

  ClassScore get best => top3.first;

  /// Gerçek sonuçta ısı haritası yalnızca sunucu gönderdiyse gösterilir;
  /// mock modda örnek gradyan çizilir.
  bool get hasHeatmap => heatmap != null || isSample;
}
