import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/scan_frame.dart';
import '../../../product/components/display/sticker.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_angles.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import 'home_skin.dart';

/// Mor hero kartı: örnek cilt, köşe çerçevesi ve etiketler.
final class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.violet,
        borderRadius: AppRadius.allPanel,
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, box) {
          final skin = math.min(
            box.maxHeight * AppRatios.skinOfHeroHeight,
            box.maxWidth * AppRatios.skinOfHeroWidth,
          );
          final frame = skin * AppRatios.frameOfSkin;
          return Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: SizedBox.square(
                  dimension: skin,
                  child: const HomeSkin(),
                ),
              ),
              Center(
                child: ScanFrame(width: frame, height: frame),
              ),
              Positioned(
                left: AppSizes.huge,
                top: AppSizes.mega,
                child: Sticker(
                  LocaleKeys.home_conditionsBadge.tr(
                    args: ['${AppConstants.conditionCount}'],
                  ),
                  degrees: AppAngles.tiltLeft,
                  size: AppFontSizes.body,
                ),
              ),
              Positioned(
                right: AppSizes.huge,
                bottom: AppSizes.mega,
                child: Sticker(
                  LocaleKeys.home_aiBadge.tr(),
                  background: AppColors.white,
                  degrees: AppAngles.tiltRight,
                  size: AppFontSizes.body,
                ),
              ),
              Positioned(
                left: AppSizes.giant,
                bottom: AppSizes.giant,
                child: _HeroChip(LocaleKeys.home_trainedChip.tr()),
              ),
            ],
          );
        },
      ),
    );
  }
}

final class _HeroChip extends StatelessWidget {
  final String text;

  const _HeroChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.horizontalXL + AppPaddings.verticalS,
      decoration: BoxDecoration(
        color: AppColors.whiteGlassSoft,
        borderRadius: AppRadius.allFull,
      ),
      child: Text(
        text,
        style: AppTheme.body(
          AppFontSizes.caption,
          color: AppColors.white,
          weight: FontWeight.w600,
          height: AppRatios.lineHeightLabel,
        ),
      ),
    );
  }
}
