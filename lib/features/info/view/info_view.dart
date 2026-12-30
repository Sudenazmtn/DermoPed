import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/app_bar/screen_header.dart';
import '../../../product/components/feedback/disclaimer.dart';
import '../../../product/data/conditions.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../widget/info_bullet.dart';
import '../widget/info_header_card.dart';
import '../widget/info_save_button.dart';
import '../widget/info_section_card.dart';
import '../widget/info_stats_card.dart';

/// 5 · Durum bilgi kartı
final class InfoView extends StatelessWidget {
  final String conditionKey;

  /// Kartın açıldığı tarama; varsa sağ üstteki buton onu kaydeder.
  final ScanResult? scan;

  const InfoView({super.key, required this.conditionKey, this.scan});

  @override
  Widget build(BuildContext context) {
    final info = conditionOf(conditionKey);
    final scan = this.scan;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: AppPaddings.screen + AppPaddings.bottomMega,
          children: [
            ScreenHeader(
              backTooltipKey: LocaleKeys.info_backTooltip,
              trailing: scan == null ? null : InfoSaveButton(scan: scan),
            ),
            const SizedBox(height: AppSizes.huge),
            InfoHeaderCard(info: info),
            const SizedBox(height: AppSizes.huge),
            InfoSectionCard(
              titleKey: LocaleKeys.info_looks,
              child: Column(
                children: [for (final line in info.looks) InfoBullet(line)],
              ),
            ),
            const SizedBox(height: AppSizes.huge),
            InfoSectionCard(
              titleKey: LocaleKeys.info_whenDoctor,
              color: AppColors.amberSoft,
              child: Text(
                LocaleKeys.info_whenDoctorText.tr(),
                style: AppTheme.body(
                  AppFontSizes.body,
                  height: AppRatios.lineHeightParagraph,
                ),
              ),
            ),
            const SizedBox(height: AppSizes.huge),
            InfoStatsCard(conditionKey: conditionKey),
            const SizedBox(height: AppSizes.mega),
            const Disclaimer(
              textKey: LocaleKeys.info_disclaimer,
              showIcon: false,
            ),
          ],
        ),
      ),
    );
  }
}
