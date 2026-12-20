import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

/// Görüntüyü verilen bayt sınırına sığana kadar küçültür.
class ImageShrinker {
  ImageShrinker._();

  /// Denenen uzun kenarlar (piksel), büyükten küçüğe.
  static const List<int> _sides = [512, 384, 256, 128];

  /// Zaten sığıyorsa aynen döner; küçültülen görüntü PNG olur.
  static Future<Uint8List> fit(Uint8List bytes, int maxBytes) async {
    if (bytes.length <= maxBytes) return bytes;
    final codec = await ui.instantiateImageCodec(bytes);
    final source = (await codec.getNextFrame()).image;
    codec.dispose();
    try {
      for (final side in _sides) {
        final small = await _resize(source, side);
        if (small.length <= maxBytes) return small;
      }
    } finally {
      source.dispose();
    }
    throw StateError('Görüntü yeterince küçültülemedi');
  }

  static Future<Uint8List> _resize(ui.Image source, int side) async {
    final full = ui.Size(source.width.toDouble(), source.height.toDouble());
    final scale = math.min(1.0, side / full.longestSide);
    final width = math.max(1, (full.width * scale).round());
    final height = math.max(1, (full.height * scale).round());
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder).drawImageRect(
      source,
      ui.Offset.zero & full,
      ui.Offset.zero & ui.Size(width.toDouble(), height.toDouble()),
      ui.Paint()..filterQuality = ui.FilterQuality.medium,
    );
    final picture = recorder.endRecording();
    final image = await picture.toImage(width, height);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    picture.dispose();
    image.dispose();
    if (data == null) throw StateError('Görüntü küçültülemedi');
    return data.buffer.asUint8List();
  }
}
