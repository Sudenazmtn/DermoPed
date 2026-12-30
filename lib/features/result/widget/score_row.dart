import 'package:material_ui/material_ui.dart';

import '../../../product/data/conditions.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/class_score.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'probability_bar.dart';

/// Sonuç ekranında 2. ve 3. olası durum satırı.
final class ScoreRow extends StatelessWidget {
  final ClassScore score;
  final VoidCallback onTap;

  const ScoreRow({super.key, required this.score, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.allTiny,
      onTap: onTap,
      child: Padding(
        padding: AppPaddings.horizontalXXL + AppPaddings.verticalXS,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    conditionOf(score.key).name,
                    style: AppTheme.body(
                      AppFontSizes.bodyLarge,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  score.percent,
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    weight: FontWeight.w700,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.m),
            ProbabilityBar(
              value: score.prob,
              track: AppColors.violetSoft,
              fill: AppColors.violetBar,
            ),
          ],
        ),
      ),
    );
  }
}
