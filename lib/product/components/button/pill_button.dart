import 'package:material_ui/material_ui.dart';

import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_sizes.dart';

/// Tasarımdaki hap şeklindeki ana buton.
final class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final double height;
  final double fontSize;

  const PillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.background = AppColors.ink,
    this.foreground = AppColors.white,
    this.icon,
    this.height = AppSizes.buttonTall,
    this.fontSize = AppFontSizes.button,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          shape: const StadiumBorder(),
          padding: AppPaddings.horizontalXXXL,
          textStyle: AppTheme.body(fontSize, weight: FontWeight.w700),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppIconSizes.standard),
              const SizedBox(width: AppSizes.l),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}
