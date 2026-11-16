// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quality_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QualityReport _$QualityReportFromJson(Map<String, dynamic> json) =>
    _QualityReport(
      brightnessOk: json['brightness_ok'] as bool? ?? true,
      sharpnessOk: json['sharpness_ok'] as bool? ?? true,
      contrastOk: json['contrast_ok'] as bool? ?? true,
    );

Map<String, dynamic> _$QualityReportToJson(_QualityReport instance) =>
    <String, dynamic>{
      'brightness_ok': instance.brightnessOk,
      'sharpness_ok': instance.sharpnessOk,
      'contrast_ok': instance.contrastOk,
    };
