import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/surface/app_card.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/quality_report.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Parlaklık / Netlik / Kontrast satırlarının beyaz kartı.
final class QualityRowsCard extends StatelessWidget {
  final QualityReport quality;

  const QualityRowsCard({super.key, required this.quality});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: AppPaddings.allM,
      radius: AppRadius.allTile,
      child: Column(
        children: [
          _QualityRow(
            LocaleKeys.quality_brightness,
            LocaleKeys.quality_brightnessSub,
            quality.brightnessOk,
          ),
          const SizedBox(height: AppSizes.m),
          _QualityRow(
            LocaleKeys.quality_sharpness,
            LocaleKeys.quality_sharpnessSub,
            quality.sharpnessOk,
          ),
          const SizedBox(height: AppSizes.m),
          _QualityRow(
            LocaleKeys.quality_contrast,
            LocaleKeys.quality_contrastSub,
            quality.contrastOk,
          ),
        ],
      ),
    );
  }
}

final class _QualityRow extends StatelessWidget {
  final String titleKey;
  final String subtitleKey;
  final bool ok;

  const _QualityRow(this.titleKey, this.subtitleKey, this.ok);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.horizontalXL + AppPaddings.verticalL,
      decoration: BoxDecoration(
        color: ok ? AppColors.transparent : AppColors.amberSoft,
        borderRadius: AppRadius.allSmall,
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.iconTile,
            height: AppSizes.iconTile,
            decoration: BoxDecoration(
              color: ok ? AppColors.greenSoft : AppColors.amber,
              borderRadius: AppRadius.allTiny,
            ),
            child: Icon(
              ok ? Icons.check : Icons.priority_high,
              size: AppIconSizes.chip,
              color: ok ? AppColors.green : AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSizes.xl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleKey.tr(),
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitleKey.tr(),
                  style: AppTheme.body(
                    AppFontSizes.caption,
                    color: AppColors.mutedSoft,
                  ),
                ),
              ],
            ),
          ),
          Text(
            (ok ? LocaleKeys.quality_ok : LocaleKeys.quality_low).tr(),
            style: AppTheme.body(
              AppFontSizes.small,
              weight: ok ? FontWeight.w600 : FontWeight.w700,
              color: ok ? AppColors.green : AppColors.amberInk,
            ),
          ),
        ],
      ),
    );
  }
}
