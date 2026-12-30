import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// "Taramaya başla" — sağında lime ok dairesi olan koyu hap.
final class HomeStartButton extends StatelessWidget {
  final VoidCallback onTap;

  const HomeStartButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink,
      borderRadius: AppRadius.allHero,
      child: InkWell(
        borderRadius: AppRadius.allHero,
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.buttonHero,
          child: Padding(
            padding: AppPaddings.leftMega + AppPaddings.rightM,
            child: Row(
              children: [
                Text(
                  LocaleKeys.home_start.tr(),
                  style: AppTheme.body(
                    AppFontSizes.button,
                    color: AppColors.white,
                    weight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Container(
                  width: AppSizes.touch,
                  height: AppSizes.touch,
                  decoration: const BoxDecoration(
                    color: AppColors.lime,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: AppColors.ink,
                    size: AppIconSizes.standard,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
