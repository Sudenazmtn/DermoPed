import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/data/conditions.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/class_score.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'probability_bar.dart';

/// Sonuç ekranında en olası durumun mor kartı.
final class BestScoreCard extends StatelessWidget {
  final ClassScore score;
  final VoidCallback onTap;

  const BestScoreCard({super.key, required this.score, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.violet,
      borderRadius: AppRadius.allCard,
      child: InkWell(
        borderRadius: AppRadius.allCard,
        onTap: onTap,
        child: Padding(
          padding: AppPaddings.allXXL,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      conditionOf(score.key).name,
                      style: AppTheme.body(
                        AppFontSizes.button,
                        color: AppColors.white,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    score.percent,
                    style: AppTheme.display(
                      AppFontSizes.percent,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.m),
              ProbabilityBar(
                value: score.prob,
                track: AppColors.whiteTrack,
                fill: AppColors.lime,
              ),
              const SizedBox(height: AppSizes.m),
              Text(
                LocaleKeys.result_details.tr(),
                style: AppTheme.body(
                  AppFontSizes.caption,
                  color: AppColors.violetTint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
