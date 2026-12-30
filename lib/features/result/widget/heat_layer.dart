import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Fotoğrafın üstüne bindirilen ısı haritası ve lejantı.
/// [heatmap] null ise (yalnızca mock modda) örnek bir gradyan çizilir.
final class HeatLayer extends StatelessWidget {
  final Uint8List? heatmap;

  const HeatLayer({super.key, this.heatmap});

  static const Alignment _sampleCenter = Alignment(-0.05, -0.1);

  @override
  Widget build(BuildContext context) {
    final bytes = heatmap;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (bytes != null)
          Opacity(
            opacity: AppRatios.heatmapOpacity,
            child: Image.memory(bytes, fit: BoxFit.cover),
          )
        else
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: _sampleCenter,
                radius: AppRatios.heatRadius,
                colors: AppColors.heatSample,
                stops: AppColors.heatSampleStops,
              ),
            ),
          ),
        const Positioned(
          left: AppSizes.xxl,
          bottom: AppSizes.xxl,
          child: _HeatLegend(),
        ),
      ],
    );
  }
}

final class _HeatLegend extends StatelessWidget {
  const _HeatLegend();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.horizontalXL + AppPaddings.verticalM,
      decoration: BoxDecoration(
        color: AppColors.inkOverlay,
        borderRadius: AppRadius.allFull,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppSizes.legendBar,
            height: AppSizes.barHeight,
            decoration: BoxDecoration(
              borderRadius: AppRadius.allBar,
              gradient: const LinearGradient(colors: AppColors.heatLegend),
            ),
          ),
          const SizedBox(width: AppSizes.m),
          Text(
            LocaleKeys.result_legend.tr(),
            style: AppTheme.body(
              AppFontSizes.caption,
              color: AppColors.white,
              weight: FontWeight.w600,
              height: AppRatios.lineHeightLabel,
            ),
          ),
        ],
      ),
    );
  }
}
