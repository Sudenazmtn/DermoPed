import 'package:material_ui/material_ui.dart';

import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_ratios.dart';
import '../../utils/constants/app_sizes.dart';

/// Seçili olunca koyulaşan hap seçici (Fotoğraf / Isı haritası, geçmiş filtreleri).
final class ChoicePill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  final Color inactiveBackground;
  final double radius;

  const ChoicePill({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
    this.inactiveBackground = AppColors.transparent,
    this.radius = AppRadius.chip,
  });

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(radius);
    return Semantics(
      selected: active,
      button: true,
      child: Material(
        color: active ? AppColors.ink : inactiveBackground,
        borderRadius: shape,
        child: InkWell(
          borderRadius: shape,
          onTap: onTap,
          child: Container(
            height: AppSizes.touch,
            padding: AppPaddings.horizontalXXXL,
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: AppTheme.body(
                  AppFontSizes.body,
                  weight: FontWeight.w700,
                  color: active ? AppColors.white : AppColors.muted,
                  height: AppRatios.lineHeightLabel,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
