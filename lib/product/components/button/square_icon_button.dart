import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_sizes.dart';

/// 52x52 yuvarlatılmış kare ikon butonu (kamera ekranı: galeri, kamera çevir).
final class SquareIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const SquareIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.darkCard,
      borderRadius: AppRadius.allSmall,
      child: IconButton(
        icon: Icon(icon, size: AppIconSizes.large),
        color: AppColors.white,
        tooltip: tooltip,
        constraints: const BoxConstraints.tightFor(
          width: AppSizes.squareButton,
          height: AppSizes.squareButton,
        ),
        onPressed: onTap,
      ),
    );
  }
}
