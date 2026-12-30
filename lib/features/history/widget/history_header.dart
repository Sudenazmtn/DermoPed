import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/sticker.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_angles.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'history_clear_button.dart';

/// "Geçmiş" başlığı, tarama sayısı ve (geçmiş boş değilse) temizle butonu.
final class HistoryHeader extends StatelessWidget {
  final int count;

  const HistoryHeader({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            LocaleKeys.history_title.tr(),
            style: AppTheme.display(
              AppFontSizes.pageTitle,
              letterSpacing: AppRatios.letterSpacingHero,
            ),
          ),
        ),
        Sticker(
          LocaleKeys.history_count.tr(args: ['$count']),
          degrees: AppAngles.tiltRightSoft,
        ),
        if (count > 0) ...[
          const SizedBox(width: AppSizes.m),
          const HistoryClearButton(),
        ],
      ],
    );
  }
}
