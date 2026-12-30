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

/// Lime "Bu bir tanı değil" kutusu.
final class NotADiagnosis extends StatelessWidget {
  const NotADiagnosis({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.lime,
      padding: AppPaddings.allXXXL,
      radius: AppRadius.allTile,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.gpp_maybe_outlined,
            color: AppColors.ink,
            size: AppIconSizes.large,
          ),
          const SizedBox(width: AppSizes.xl),
          Expanded(
            child: Text(
              LocaleKeys.result_notDiagnosis.tr(),
              style: AppTheme.body(AppFontSizes.body, weight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
