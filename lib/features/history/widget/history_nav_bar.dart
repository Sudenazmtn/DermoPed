import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Geçmiş ekranının altındaki koyu gezinme çubuğu: Ana sayfa · Tara · Geçmiş.
final class HistoryNavBar extends StatelessWidget {
  const HistoryNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allM,
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: AppRadius.allPanel,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavIcon(
            icon: Icons.home_outlined,
            label: LocaleKeys.history_navHome.tr(),
            onTap: () => const HomeRoute().go(context),
          ),
          _ScanButton(
            onTap: () => const CaptureRoute().pushReplacement(context),
          ),
          _NavIcon(
            icon: Icons.history,
            label: LocaleKeys.history_navHistory.tr(),
            active: true,
          ),
        ],
      ),
    );
  }
}

final class _ScanButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ScanButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lime,
      borderRadius: AppRadius.allPill,
      child: InkWell(
        borderRadius: AppRadius.allPill,
        onTap: onTap,
        child: Container(
          height: AppSizes.navItemHeight,
          padding: AppPaddings.horizontalPill,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.crop_free,
                size: AppIconSizes.standard,
                color: AppColors.ink,
              ),
              const SizedBox(width: AppSizes.m),
              Text(
                LocaleKeys.history_navScan.tr(),
                style: AppTheme.body(
                  AppFontSizes.bodyLarge,
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _NavIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool active;

  const _NavIcon({
    required this.icon,
    required this.label,
    this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: active,
      child: Material(
        color: active ? AppColors.navActive : AppColors.transparent,
        borderRadius: AppRadius.allPill,
        child: IconButton(
          icon: Icon(icon, size: AppIconSizes.large),
          color: active ? AppColors.white : AppColors.navInactive,
          tooltip: label,
          onPressed: onTap ?? () {},
          constraints: const BoxConstraints.tightFor(
            width: AppSizes.navItemWidth,
            height: AppSizes.navItemHeight,
          ),
        ),
      ),
    );
  }
}
