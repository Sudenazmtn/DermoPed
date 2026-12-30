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

/// Çekim ipucu kutusu.
final class CaptureTip extends StatelessWidget {
  const CaptureTip({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.darkCard,
      padding: AppPaddings.horizontalXXXL + AppPaddings.verticalXXL,
      radius: AppRadius.allCard,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline,
            color: AppColors.lime,
            size: AppIconSizes.standard,
          ),
          const SizedBox(width: AppSizes.xl),
          Expanded(
            child: Text(
              LocaleKeys.capture_tip.tr(),
              style: AppTheme.body(
                AppFontSizes.body,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
