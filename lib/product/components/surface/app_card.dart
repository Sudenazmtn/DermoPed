import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_radius.dart';

/// Yuvarlak köşeli düz kart; kart gibi çizilmiş `Container` yerine kullanılır.
final class AppCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  final BorderRadius? radius;

  const AppCard({
    super.key,
    required this.child,
    this.color = AppColors.white,
    this.padding = AppPaddings.allGiant,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: radius ?? AppRadius.allImage,
      ),
      child: child,
    );
  }
}
