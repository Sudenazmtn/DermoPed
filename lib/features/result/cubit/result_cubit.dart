import 'package:flutter_bloc/flutter_bloc.dart';

import 'result_state.dart';

/// Sonuç ekranının görünüm durumu (Fotoğraf / Isı haritası).
final class ResultCubit extends Cubit<ResultState> {
  ResultCubit({required bool hasHeatmap})
    : super(ResultState(showHeat: hasHeatmap));

  void showPhoto() => emit(state.copyWith(showHeat: false));

  void showHeatmap() => emit(state.copyWith(showHeat: true));
}
