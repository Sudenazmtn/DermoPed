import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_sizes.dart';

/// Lekeyi çerçeveleyen dört köşe işareti (karşılama ve kamera ekranı).
final class ScanFrame extends StatelessWidget {
  final double width;
  final double height;
  final double corner;
  final double radius;
  final Color color;

  const ScanFrame({
    super.key,
    required this.width,
    required this.height,
    this.corner = AppSizes.frameCorner,
    this.radius = AppRadius.tiny,
    this.color = AppColors.lime,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _CornerPainter(corner: corner, radius: radius, color: color),
        ),
      ),
    );
  }
}

final class _CornerPainter extends CustomPainter {
  final double corner;
  final double radius;
  final Color color;

  const _CornerPainter({
    required this.corner,
    required this.radius,
    required this.color,
  });

  static const double _stroke = AppSizes.frameStroke;
  static const double _half = _stroke / 2;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    final w = size.width - _half;
    final b = size.height - _half;
    final r = Radius.circular(radius);

    canvas
      ..drawPath(
        Path()
          ..moveTo(_half, corner)
          ..lineTo(_half, _half + radius)
          ..arcToPoint(Offset(_half + radius, _half), radius: r)
          ..lineTo(corner, _half),
        paint,
      )
      ..drawPath(
        Path()
          ..moveTo(w - corner + _half, _half)
          ..lineTo(w - radius, _half)
          ..arcToPoint(Offset(w, _half + radius), radius: r)
          ..lineTo(w, corner),
        paint,
      )
      ..drawPath(
        Path()
          ..moveTo(_half, b - corner + _half)
          ..lineTo(_half, b - radius)
          ..arcToPoint(Offset(_half + radius, b), radius: r, clockwise: false)
          ..lineTo(corner, b),
        paint,
      )
      ..drawPath(
        Path()
          ..moveTo(w - corner + _half, b)
          ..lineTo(w - radius, b)
          ..arcToPoint(Offset(w, b - radius), radius: r, clockwise: false)
          ..lineTo(w, b - corner + _half),
        paint,
      );
  }

  @override
  bool shouldRepaint(_CornerPainter old) =>
      old.corner != corner || old.radius != radius || old.color != color;
}
