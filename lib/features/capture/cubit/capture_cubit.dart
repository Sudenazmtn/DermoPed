import 'dart:ui' show Size;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../product/init/di/di_manager.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../../product/utils/enums/view_status.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'capture_state.dart';

final class CaptureCubit extends Cubit<CaptureState> {
  CaptureCubit() : super(const CaptureState());

  bool _adding = false;

  /// Galeriden ya da telefonun kamera uygulamasından bir fotoğraf ekler;
  /// analiz [analyze] ile başlar.
  Future<void> pick(ImageSource source, {bool front = false}) => _add(
    'pick',
    () => DIManager.imagePickerService.pick(source, front: front),
  );

  /// Canlı kameradan çeker; yalnızca çerçevenin içi eklenir.
  Future<void> shoot(CameraController controller, {required Size viewport}) =>
      _add(
        'shoot',
        () => DIManager.cameraService.takePhoto(
          controller,
          viewport: viewport,
          frame: AppSizes.captureFrame,
        ),
      );

  Future<void> _add(String method, Future<Uint8List?> Function() load) async {
    if (_adding || state.status.isLoading || !state.canAddPhoto) return;
    _adding = true;
    emit(state.copyWith(status: ViewStatus.initial, errorMessage: null));
    try {
      final bytes = await load();
      if (isClosed || bytes == null) return;
      emit(state.copyWith(photos: [...state.photos, bytes]));
    } on Object catch (e, st) {
      _fail(method, e, st);
    } finally {
      _adding = false;
    }
  }

  void removePhoto(int index) {
    if (state.status.isLoading) return;
    emit(state.copyWith(photos: [...state.photos]..removeAt(index)));
  }

  /// Eklenen fotoğrafları birlikte analiz eder. Hata olursa fotoğraflar kalır,
  /// kullanıcı yeniden deneyebilir.
  Future<void> analyze() async {
    if (state.status.isLoading || !state.hasPhotos) return;
    emit(
      state.copyWith(
        status: ViewStatus.loading,
        errorMessage: null,
        pending: null,
      ),
    );
    try {
      final result = await DIManager.apiService.analyze(state.photos);
      if (isClosed) return;
      DIManager.historyCubit.add(result, completed: result.quality.allOk);
      emit(
        state.copyWith(
          status: ViewStatus.success,
          photos: const [],
          last: result,
          pending: result,
        ),
      );
    } on Object catch (e, st) {
      _fail('analyze', e, st);
    }
  }

  void _fail(String method, Object e, StackTrace st) {
    debugPrint('CaptureCubit.$method: $e\n$st');
    if (isClosed) return;
    emit(
      state.copyWith(
        status: ViewStatus.failure,
        errorMessage: ErrorMessageMapper.fromException(e),
      ),
    );
  }

  void consumePending() => emit(state.copyWith(pending: null));
}
