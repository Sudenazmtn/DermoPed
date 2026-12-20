import 'dart:ui' show Size;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

import '../utils/constants/app_constants.dart';
import '../utils/image/frame_cropper.dart';

/// Canlı kamera: kamerayı açar ve çerçevenin içini fotoğraf olarak verir.
/// Yalnızca görüntü alınır, ses kaydedilmez.
class CameraService {
  List<CameraDescription> _cameras = const [];

  /// Cihazda hem ön hem arka kamera varsa true ([open] sonrası geçerli).
  bool get canSwitch =>
      _has(CameraLensDirection.front) && _has(CameraLensDirection.back);

  bool _has(CameraLensDirection lens) =>
      _cameras.any((c) => c.lensDirection == lens);

  /// İstenen yöndeki kamerayı (yoksa ilk kamerayı) açar. Kamera yoksa ya da
  /// izin verilmezse [CameraException].
  Future<CameraController> open({required bool front}) async {
    if (_cameras.isEmpty) _cameras = await availableCameras();
    if (_cameras.isEmpty) {
      throw CameraException(AppConstants.noCameraCode, 'Kamera bulunamadı');
    }
    final lens = front ? CameraLensDirection.front : CameraLensDirection.back;
    final controller = CameraController(
      _cameras.firstWhere(
        (c) => c.lensDirection == lens,
        orElse: () => _cameras.first,
      ),
      ResolutionPreset.high,
      enableAudio: false,
    );
    try {
      await controller.initialize();
      await _turnOffFlash(controller);
      return controller;
    } on Object {
      controller.dispose().ignore();
      rethrow;
    }
  }

  /// Fotoğraf çeker ve [viewport] içindeki çerçevenin gösterdiği kareyi keser.
  Future<Uint8List> takePhoto(
    CameraController controller, {
    required Size viewport,
    required double frame,
  }) async {
    final file = await controller.takePicture();
    return FrameCropper.crop(
      await file.readAsBytes(),
      viewport: viewport,
      frame: frame,
    );
  }

  /// Flaş parlaması rengi bozar. Flaşı olmayan cihaz hata verir; önemsizdir.
  Future<void> _turnOffFlash(CameraController controller) async {
    if (kIsWeb) return;
    try {
      await controller.setFlashMode(FlashMode.off);
    } on CameraException catch (e) {
      debugPrint('CameraService: flaş kapatılamadı: $e');
    }
  }
}
