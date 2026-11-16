import 'package:freezed_annotation/freezed_annotation.dart';

import '../init/localization/locale_keys.g.dart';

part 'quality_report.freezed.dart';
part 'quality_report.g.dart';

/// Görüntü kalitesi kontrolü. DermoPed'deki kalite ölçümleriyle aynı üç ölçüt:
/// ortalama luminans, Laplacian varyansı, RMS kontrast.
/// Birden fazla sorun varsa öncelik: netlik → parlaklık → kontrast.
/// Getter'lar çeviri anahtarı döner; ekran `.tr()` ile gösterir.
@freezed
abstract class QualityReport with _$QualityReport {
  const factory QualityReport({
    @JsonKey(name: 'brightness_ok') @Default(true) bool brightnessOk,
    @JsonKey(name: 'sharpness_ok') @Default(true) bool sharpnessOk,
    @JsonKey(name: 'contrast_ok') @Default(true) bool contrastOk,
  }) = _QualityReport;

  const QualityReport._();

  factory QualityReport.fromJson(Map<String, dynamic> json) =>
      _$QualityReportFromJson(json);

  bool get allOk => brightnessOk && sharpnessOk && contrastOk;

  String get badgeKey => _pick(
    blurry: LocaleKeys.quality_badgeBlurry,
    light: LocaleKeys.quality_badgeLight,
    contrast: LocaleKeys.quality_badgeContrast,
    ok: LocaleKeys.quality_badgeOk,
  );

  String get headlineKey => _pick(
    blurry: LocaleKeys.quality_headlineBlurry,
    light: LocaleKeys.quality_headlineLight,
    contrast: LocaleKeys.quality_headlineContrast,
    ok: LocaleKeys.quality_headlineOk,
  );

  String get detailKey => _pick(
    blurry: LocaleKeys.quality_detailBlurry,
    light: LocaleKeys.quality_detailLight,
    contrast: LocaleKeys.quality_detailContrast,
    ok: LocaleKeys.quality_detailOk,
  );

  /// Geçmişte tamamlanmayan taramanın kısa nedeni.
  String get issueKey => _pick(
    blurry: LocaleKeys.quality_issueBlurry,
    light: LocaleKeys.quality_issueLight,
    contrast: LocaleKeys.quality_issueContrast,
    ok: LocaleKeys.quality_issueOk,
  );

  String _pick({
    required String blurry,
    required String light,
    required String contrast,
    required String ok,
  }) {
    if (!sharpnessOk) return blurry;
    if (!brightnessOk) return light;
    if (!contrastOk) return contrast;
    return ok;
  }
}
