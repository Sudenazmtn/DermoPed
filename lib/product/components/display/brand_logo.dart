import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_sizes.dart';

/// Uygulama logosu: mor daire içinde lime nokta.
final class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  static const Alignment _dotAlignment = Alignment(0.3, -0.3);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.logo,
      height: AppSizes.logo,
      alignment: _dotAlignment,
      decoration: const BoxDecoration(
        color: AppColors.violet,
        shape: BoxShape.circle,
      ),
      child: Container(
        width: AppSizes.logoDot,
        height: AppSizes.logoDot,
        decoration: const BoxDecoration(
          color: AppColors.lime,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
