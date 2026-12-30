import 'package:material_ui/material_ui.dart';

import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Mor noktalı madde satırı.
final class InfoBullet extends StatelessWidget {
  final String text;

  const InfoBullet(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.bottomL,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSizes.dot,
            height: AppSizes.dot,
            margin: AppPaddings.topS,
            decoration: const BoxDecoration(
              color: AppColors.violet,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSizes.l),
          Expanded(child: Text(text, style: AppTheme.body(AppFontSizes.body))),
        ],
      ),
    );
  }
}
