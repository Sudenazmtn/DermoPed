import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/data/conditions.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'info_section_card.dart';

/// "Modelimiz bu sınıfta" kartı: hasta · görüntü · test F1 + kaynak.
final class InfoStatsCard extends StatelessWidget {
  final String conditionKey;

  const InfoStatsCard({super.key, required this.conditionKey});

  @override
  Widget build(BuildContext context) {
    final stats = modelStats[conditionKey] ?? AppConstants.statPlaceholders;
    return InfoSectionCard(
      titleKey: LocaleKeys.info_modelStats,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Stat(stats[0], LocaleKeys.info_patients.tr()),
              const SizedBox(width: AppSizes.m),
              _Stat(stats[1], LocaleKeys.info_images.tr()),
              const SizedBox(width: AppSizes.m),
              _Stat(stats[2], LocaleKeys.info_f1.tr()),
            ],
          ),
          const SizedBox(height: AppSizes.xl),
          Text(
            LocaleKeys.common_datasetSource.tr(),
            style: AppTheme.body(
              AppFontSizes.caption,
              color: AppColors.mutedSoft,
            ),
          ),
        ],
      ),
    );
  }
}

final class _Stat extends StatelessWidget {
  final String value;
  final String label;

  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: AppPaddings.allXL,
        decoration: BoxDecoration(
          color: AppColors.bg,
          borderRadius: AppRadius.allChip,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTheme.display(AppFontSizes.sectionTitle)),
            const SizedBox(height: AppSizes.xxxs),
            Text(
              label,
              style: AppTheme.body(
                AppFontSizes.caption,
                color: AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
