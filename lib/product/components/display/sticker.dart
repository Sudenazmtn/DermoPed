import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_angles.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_ratios.dart';
import '../../utils/constants/app_sizes.dart';

/// Hafif eğik "sticker" etiketi.
final class Sticker extends StatelessWidget {
  final String text;
  final Color background;
  final Color foreground;
  final double degrees;
  final IconData? icon;
  final double size;

  const Sticker(
    this.text, {
    super.key,
    this.background = AppColors.lime,
    this.foreground = AppColors.ink,
    this.degrees = AppAngles.none,
    this.icon,
    this.size = AppFontSizes.small,
  });

  static const double _halfTurn = 180;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: degrees * math.pi / _halfTurn,
      child: Container(
        padding: AppPaddings.horizontalXXL + AppPaddings.verticalM,
        decoration: BoxDecoration(
          color: background,
          borderRadius: AppRadius.allFull,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppIconSizes.small, color: foreground),
              const SizedBox(width: AppSizes.s),
            ],
            Text(
              text,
              style: AppTheme.body(
                size,
                color: foreground,
                weight: FontWeight.w700,
                height: AppRatios.lineHeightLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
