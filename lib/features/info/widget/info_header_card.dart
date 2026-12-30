import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/sticker.dart';
import '../../../product/components/surface/app_card.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/condition_info.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Mor başlık kartı: etiketler, ad, alt başlık.
final class InfoHeaderCard extends StatelessWidget {
  final ConditionInfo info;

  const InfoHeaderCard({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    final tags = info.tags;
    return AppCard(
      color: AppColors.violet,
      padding: AppPaddings.allMega,
      radius: AppRadius.allPanel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSizes.m,
            runSpacing: AppSizes.m,
            children: [
              for (var i = 0; i < tags.length; i++)
                Sticker(
                  tags[i],
                  size: AppFontSizes.caption,
                  background: i == 0 ? AppColors.lime : AppColors.whiteGlass,
                  foreground: i == 0 ? AppColors.ink : AppColors.white,
                ),
            ],
          ),
          const SizedBox(height: AppSizes.l),
          Text(
            info.name,
            style: AppTheme.display(
              AppFontSizes.conditionTitle,
              color: AppColors.white,
              height: AppRatios.lineHeightTight,
              letterSpacing: AppRatios.letterSpacingTitle,
            ),
          ),
          if (info.subtitle.isNotEmpty) ...[
            const SizedBox(height: AppSizes.l),
            Text(
              info.subtitle,
              style: AppTheme.body(
                AppFontSizes.body,
                color: AppColors.violetTint,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
