import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/surface/app_card.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Modelin en yüksek olasılığı düşükse gösterilen "emin değil" kutusu.
final class UncertainNotice extends StatelessWidget {
  const UncertainNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.amberSoft,
      padding: AppPaddings.allXXXL,
      radius: AppRadius.allTile,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.help_outline,
            color: AppColors.amberInk,
            size: AppIconSizes.large,
          ),
          const SizedBox(width: AppSizes.xl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.result_uncertainTitle.tr(),
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    weight: FontWeight.w700,
                    color: AppColors.amberInk,
                  ),
                ),
                const SizedBox(height: AppSizes.xs),
                Text(
                  LocaleKeys.result_uncertainBody.tr(),
                  style: AppTheme.body(AppFontSizes.body),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
