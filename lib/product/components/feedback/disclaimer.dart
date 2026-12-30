import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_sizes.dart';

/// Her ekranda görünen "tanı değildir" uyarısı.
final class Disclaimer extends StatelessWidget {
  final String textKey;
  final Color color;
  final bool showIcon;

  const Disclaimer({
    super.key,
    this.textKey = LocaleKeys.common_disclaimer,
    this.color = AppColors.muted,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showIcon) ...[
          Icon(Icons.shield_outlined, size: AppIconSizes.tiny, color: color),
          const SizedBox(width: AppSizes.m),
        ],
        Flexible(
          child: Text(
            textKey.tr(),
            textAlign: TextAlign.center,
            style: AppTheme.body(AppFontSizes.caption, color: color),
          ),
        ),
      ],
    );
  }
}
