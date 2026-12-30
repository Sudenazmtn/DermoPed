import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/round_icon_button.dart';
import '../../../product/components/display/brand_logo.dart';
import '../../../product/components/feedback/disclaimer.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../widget/home_hero.dart';
import '../widget/home_start_button.dart';

/// 1 · Karşılama
final class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final count = '${AppConstants.conditionCount}';
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => Padding(
            padding: AppPaddings.screen + AppPaddings.bottomGiant,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const BrandLogo(),
                    const SizedBox(width: AppSizes.m),
                    Text(
                      LocaleKeys.home_brand.tr(),
                      style: AppTheme.display(AppFontSizes.brand),
                    ),
                    const Spacer(),
                    RoundIconButton(
                      icon: Icons.person_outline,
                      tooltip: LocaleKeys.account_title.tr(),
                      onTap: () => const AccountRoute().push<void>(context),
                    ),
                    const SizedBox(width: AppSizes.m),
                    RoundIconButton(
                      icon: Icons.history,
                      tooltip: LocaleKeys.home_historyTooltip.tr(),
                      onTap: () => const HistoryRoute().push<void>(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.giant),
                SizedBox(
                  height: (constraints.maxHeight * AppRatios.heroShare).clamp(
                    AppSizes.heroMin,
                    AppSizes.heroMax,
                  ),
                  width: double.infinity,
                  child: const HomeHero(),
                ),
                const SizedBox(height: AppSizes.giant),
                Text(
                  LocaleKeys.home_title.tr(),
                  style: AppTheme.display(
                    AppFontSizes.hero,
                    height: AppRatios.lineHeightHeading,
                    letterSpacing: AppRatios.letterSpacingHero,
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                Text(
                  LocaleKeys.home_subtitle.tr(args: [count]),
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    color: AppColors.muted,
                    height: AppRatios.lineHeightParagraph,
                  ),
                ),
                const Spacer(),
                const SizedBox(height: AppSizes.giant),
                HomeStartButton(
                  onTap: () => const CaptureRoute().push<void>(context),
                ),
                const SizedBox(height: AppSizes.xl),
                const Disclaimer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
