import 'package:material_ui/material_ui.dart';

import '../../../product/utils/constants/app_colors.dart';

/// Örnek cilt dairesi ve lekeler; konumlar dairenin boyutuna oranlıdır.
final class HomeSkin extends StatelessWidget {
  const HomeSkin({super.key});

  static const Alignment _lightCenter = Alignment(-0.3, -0.4);

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: _lightCenter,
          colors: [AppColors.skinLight, AppColors.skinDark],
        ),
      ),
      child: Stack(
        children: [
          _Spot(Alignment(-0.40, -0.32), 0.105, AppColors.skinSpot, 0.85),
          _Spot(Alignment(-0.02, -0.49), 0.067, AppColors.skinSpot, 0.75),
          _Spot(Alignment(0.27, 0.04), 0.124, AppColors.skinSpotDeep, 0.8),
          _Spot(Alignment(-0.28, 0.20), 0.057, AppColors.skinSpot, 0.7),
          _Spot(Alignment(0.48, 0.52), 0.076, AppColors.skinSpot, 0.75),
        ],
      ),
    );
  }
}

/// Tek bir leke: hizası, daireye oranı, rengi ve opaklığı tasarımdan gelir.
final class _Spot extends StatelessWidget {
  final Alignment alignment;
  final double fraction;
  final Color color;
  final double opacity;

  const _Spot(this.alignment, this.fraction, this.color, this.opacity);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: FractionallySizedBox(
        widthFactor: fraction,
        heightFactor: fraction,
        child: Opacity(
          opacity: opacity,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
