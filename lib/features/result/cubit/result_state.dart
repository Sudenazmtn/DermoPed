import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_state.freezed.dart';

@freezed
abstract class ResultState with _$ResultState {
  const factory ResultState({
    @Default(true) bool showHeat,

    /// Büyük gösterilen fotoğrafın sırası.
    @Default(0) int photoIndex,
  }) = _ResultState;
}
