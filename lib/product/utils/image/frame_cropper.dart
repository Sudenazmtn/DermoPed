import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import '../constants/app_constants.dart';

/// Kamera fotoğrafından, ekrandaki çerçevenin gösterdiği kareyi keser.
class FrameCropper {
  FrameCropper._();

  /// Çerçevenin fotoğraftaki karşılığı. Önizleme [viewport] alanını kaplayacak
  /// biçimde (cover) ve ortalı çizilir; çerçeve de ortadadır.
  static ui.Rect cropRect({
    required ui.Size image,
    required ui.Size viewport,
    required double frame,
  }) {
    final scale = math.max(
      viewport.width / image.width,
      viewport.height / image.height,
    );
    final side = scale > 0
        ? math.min(frame / scale, image.shortestSide)
        : image.shortestSide;
    return ui.Rect.fromCenter(
      center: image.center(ui.Offset.zero),
      width: side,
      height: side,
    );
  }

  /// Kesilen kare (PNG), en fazla [AppConstants.imageMaxWidth] piksel.
  static Future<Uint8List> crop(
    Uint8List bytes, {
    required ui.Size viewport,
    required double frame,
  }) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final source = (await codec.getNextFrame()).image;
    codec.dispose();
    final rect = cropRect(
      image: ui.Size(source.width.toDouble(), source.height.toDouble()),
      viewport: viewport,
      frame: frame,
    );
    final side = math.min(rect.width.round(), AppConstants.imageMaxWidth);
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder).drawImageRect(
      source,
      rect,
      ui.Offset.zero & ui.Size.square(side.toDouble()),
      ui.Paint()..filterQuality = ui.FilterQuality.medium,
    );
    final picture = recorder.endRecording();
    final cropped = await picture.toImage(side, side);
    final data = await cropped.toByteData(format: ui.ImageByteFormat.png);
    source.dispose();
    picture.dispose();
    cropped.dispose();
    if (data == null) throw StateError('Fotoğraf kesilemedi');
    return data.buffer.asUint8List();
  }
}
