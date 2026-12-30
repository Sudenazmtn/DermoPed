import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_sizes.dart';
import '../button/round_icon_button.dart';

/// Ekran üst başlığı: solda geri butonu, ortada başlık, sağda isteğe bağlı aksiyon.
/// Aksiyon yoksa sağda 44 px boşluk bırakılır ki başlık ortada kalsın.
final class ScreenHeader extends StatelessWidget {
  final String titleKey;
  final String backTooltipKey;
  final VoidCallback? onBack;
  final bool dark;
  final Widget? trailing;

  const ScreenHeader({
    super.key,
    this.titleKey = '',
    this.backTooltipKey = LocaleKeys.common_back,
    this.onBack,
    this.dark = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.touch,
      child: Row(
        children: [
          RoundIconButton(
            icon: Icons.chevron_left,
            tooltip: backTooltipKey.tr(),
            background: dark ? AppColors.darkCard : AppColors.white,
            foreground: dark ? AppColors.white : AppColors.ink,
            onTap: onBack ?? () => context.pop(),
          ),
          Expanded(
            child: Text(
              titleKey.isEmpty ? '' : titleKey.tr(),
              textAlign: TextAlign.center,
              style: AppTheme.display(
                AppFontSizes.headerTitle,
                weight: FontWeight.w700,
                color: dark ? AppColors.white : AppColors.ink,
              ),
            ),
          ),
          trailing ?? const SizedBox(width: AppSizes.touch),
        ],
      ),
    );
  }
}
