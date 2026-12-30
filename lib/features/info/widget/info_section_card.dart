import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/surface/app_card.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Başlıklı bölüm kartı ("Nasıl görünür?", "Ne zaman doktora?").
final class InfoSectionCard extends StatelessWidget {
  final String titleKey;
  final Widget child;
  final Color color;

  const InfoSectionCard({
    super.key,
    required this.titleKey,
    required this.child,
    this.color = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titleKey.tr(), style: AppTheme.display(AppFontSizes.cardTitle)),
          const SizedBox(height: AppSizes.l),
          child,
        ],
      ),
    );
  }
}
