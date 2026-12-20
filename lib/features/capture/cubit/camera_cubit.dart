import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/init/di/di_manager.dart';
import '../../../product/utils/enums/view_status.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'camera_state.dart';

/// Canlı kamerayı açar ve kapatır. Ekran görünmüyorken kamera kapalıdır.
final class CameraCubit extends Cubit<CameraState> {
  CameraCubit() : super(const CameraState());

  /// Önizlemenin ekrandaki boyutu; çerçevenin fotoğraftaki yeri bundan bulunur.
  Size viewport = Size.zero;

  /// Her açma / kapamada artar; geç biten eski bir açılış böyle anlaşılır.
  int _session = 0;
  Future<void> _closing = Future.value();

  Future<void> start() async {
    if (isClosed || state.status.isLoading || state.controller != null) return;
    final session = ++_session;
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    try {
      await _closing;
      final service = DIManager.cameraService;
      final controller = await service.open(front: state.front);
      if (isClosed || session != _session) {
        controller.dispose().ignore();
        return;
      }
      emit(
        state.copyWith(
          status: ViewStatus.success,
          controller: controller,
          canSwitch: service.canSwitch,
        ),
      );
    } on Object catch (e, st) {
      debugPrint('CameraCubit.start: $e\n$st');
      if (isClosed || session != _session) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: ErrorMessageMapper.fromException(e),
        ),
      );
    }
  }

  void stop() {
    _session++;
    _release();
    if (isClosed) return;
    emit(state.copyWith(status: ViewStatus.initial, controller: null));
  }

  Future<void> toggle() async {
    if (state.status.isLoading) return;
    stop();
    emit(state.copyWith(front: !state.front));
    await start();
  }

  void _release() {
    final controller = state.controller;
    if (controller == null) return;
    _closing = controller.dispose().catchError(
      (Object e) => debugPrint('CameraCubit: kamera kapatılamadı: $e'),
    );
  }

  @override
  Future<void> close() {
    _session++;
    _release();
    return super.close();
  }
}
