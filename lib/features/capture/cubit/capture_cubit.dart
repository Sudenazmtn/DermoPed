import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../product/init/di/di_manager.dart';
import '../../../product/utils/enums/view_status.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'capture_state.dart';

final class CaptureCubit extends Cubit<CaptureState> {
  CaptureCubit() : super(const CaptureState());

  Future<void> pick(ImageSource source) async {
    if (state.status.isLoading) return;
    emit(
      state.copyWith(
        status: ViewStatus.loading,
        errorMessage: null,
        pending: null,
      ),
    );
    try {
      final bytes = await DIManager.imagePickerService.pick(
        source,
        front: state.frontCamera,
      );
      if (isClosed) return;
      if (bytes == null) {
        emit(state.copyWith(status: ViewStatus.initial));
        return;
      }
      final result = await DIManager.apiService.analyze(bytes);
      if (isClosed) return;
      DIManager.historyCubit.add(result, completed: result.quality.allOk);
      emit(
        state.copyWith(
          status: ViewStatus.success,
          last: result,
          pending: result,
        ),
      );
    } on Object catch (e, st) {
      debugPrint('CaptureCubit.pick: $e\n$st');
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: ErrorMessageMapper.fromException(e),
        ),
      );
    }
  }

  void toggleCamera() => emit(state.copyWith(frontCamera: !state.frontCamera));

  void consumePending() => emit(state.copyWith(pending: null));
}
