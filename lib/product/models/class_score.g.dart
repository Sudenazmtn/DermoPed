// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClassScore _$ClassScoreFromJson(Map<String, dynamic> json) => _ClassScore(
  key: json['class'] as String,
  prob: (json['prob'] as num).toDouble(),
);

Map<String, dynamic> _$ClassScoreToJson(_ClassScore instance) =>
    <String, dynamic>{'class': instance.key, 'prob': instance.prob};
