import 'package:freezed_annotation/freezed_annotation.dart';

import '../utils/constants/app_constants.dart';

part 'class_score.freezed.dart';
part 'class_score.g.dart';

/// Tek bir sınıf tahmini: sınıf anahtarı (veri seti klasör adı) ve olasılık (0-1).
@freezed
abstract class ClassScore with _$ClassScore {
  const factory ClassScore({
    @JsonKey(name: 'class') required String key,
    required double prob,
  }) = _ClassScore;

  const ClassScore._();

  factory ClassScore.fromJson(Map<String, dynamic> json) =>
      _$ClassScoreFromJson(json);

  String get percent => '${(prob * AppConstants.percentScale).round()}%';
}
