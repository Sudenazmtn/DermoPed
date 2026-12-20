import 'package:flutter_bloc/flutter_bloc.dart';

import 'result_state.dart';

/// Sonuç ekranının görünüm durumu (Fotoğraf / Isı haritası).
final class ResultCubit extends Cubit<ResultState> {
  ResultCubit({required bool hasHeatmap})
    : super(ResultState(showHeat: hasHeatmap));

  void showPhoto() => emit(state.copyWith(showHeat: false));

  /// Isı haritası yalnızca ilk fotoğraf için vardır.
  void showHeatmap() => emit(state.copyWith(showHeat: true, photoIndex: 0));

  void selectPhoto(int index) =>
      emit(state.copyWith(showHeat: false, photoIndex: index));
}
