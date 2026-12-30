import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/sticker.dart';
import '../../../product/components/surface/app_card.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'best_score_card.dart';
import 'score_row.dart';

/// "En olası 3 durum" kartı.
final class ScoresCard extends StatelessWidget {
  final ScanResult result;

  const ScoresCard({super.key, required this.result});

  void _open(BuildContext context, String key) =>
      InfoRoute(conditionKey: key, $extra: result).push<void>(context);

  @override
  Widget build(BuildContext context) {
    final best = result.best;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  LocaleKeys.result_top3.tr(
                    args: ['${AppConstants.topPredictions}'],
                  ),
                  style: AppTheme.display(AppFontSizes.sectionTitle),
                ),
              ),
              if (result.isSample)
                Sticker(
                  LocaleKeys.result_sample.tr(),
                  background: AppColors.violetSoft,
                  foreground: AppColors.violet,
                  size: AppFontSizes.tag,
                ),
            ],
          ),
          if (result.isAverage)
            Text(
              LocaleKeys.result_average.tr(args: ['${result.photoCount}']),
              style: AppTheme.body(
                AppFontSizes.caption,
                color: AppColors.muted,
              ),
            ),
          const SizedBox(height: AppSizes.xxl),
          BestScoreCard(score: best, onTap: () => _open(context, best.key)),
          for (final score in result.top3.skip(1)) ...[
            const SizedBox(height: AppSizes.xxl),
            ScoreRow(score: score, onTap: () => _open(context, score.key)),
          ],
        ],
      ),
    );
  }
}
