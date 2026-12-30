import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/quality_report.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Önizlemenin altındaki Işık / Netlik / Kontrast durumu.
final class CaptureQualityChips extends StatelessWidget {
  final QualityReport quality;

  const CaptureQualityChips({super.key, required this.quality});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Chip(LocaleKeys.capture_light.tr(), quality.brightnessOk),
        const SizedBox(width: AppSizes.m),
        _Chip(LocaleKeys.capture_sharpness.tr(), quality.sharpnessOk),
        const SizedBox(width: AppSizes.m),
        _Chip(LocaleKeys.capture_contrast.tr(), quality.contrastOk),
      ],
    );
  }
}

final class _Chip extends StatelessWidget {
  final String label;
  final bool ok;

  const _Chip(this.label, this.ok);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: AppSizes.chipHeight,
        decoration: BoxDecoration(
          color: ok ? AppColors.darkOverlayStrong : AppColors.amber,
          borderRadius: AppRadius.allChip,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (ok)
              Container(
                width: AppSizes.dot,
                height: AppSizes.dot,
                decoration: const BoxDecoration(
                  color: AppColors.greenDot,
                  shape: BoxShape.circle,
                ),
              )
            else
              const Icon(
                Icons.error_outline,
                size: AppIconSizes.tiny,
                color: AppColors.ink,
              ),
            const SizedBox(width: AppSizes.s),
            Text(
              label,
              style: AppTheme.body(
                AppFontSizes.small,
                color: ok ? AppColors.white : AppColors.ink,
                weight: ok ? FontWeight.w600 : FontWeight.w700,
                height: AppRatios.lineHeightLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
