import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_sizes.dart';

/// 44x44 yuvarlak ikon butonu (geri, geçmiş vb.).
final class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final Color background;
  final Color foreground;

  const RoundIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.background = AppColors.white,
    this.foreground = AppColors.ink,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: IconButton(
        icon: Icon(icon, size: AppIconSizes.standard),
        color: foreground,
        tooltip: tooltip,
        onPressed: onTap,
        constraints: const BoxConstraints.tightFor(
          width: AppSizes.touch,
          height: AppSizes.touch,
        ),
      ),
    );
  }
}
