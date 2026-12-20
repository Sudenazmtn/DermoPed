import 'package:camera/camera.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/utils/enums/view_status.dart';

part 'camera_state.freezed.dart';

/// Canlı kameranın durumu.
@freezed
abstract class CameraState with _$CameraState {
  const factory CameraState({
    @Default(ViewStatus.initial) ViewStatus status,

    /// Açık kamera; kapalıyken null.
    CameraController? controller,
    @Default(false) bool front,

    /// Ön / arka kamera arasında geçilebiliyor mu.
    @Default(false) bool canSwitch,
    String? errorMessage,
  }) = _CameraState;
}
