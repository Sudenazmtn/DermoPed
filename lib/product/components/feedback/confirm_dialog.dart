import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_ratios.dart';
import '../button/dialog_action.dart';

/// "Vazgeç" / [confirmKey] penceresi; onaylanırsa true döner.
final class ConfirmDialog extends StatelessWidget {
  final String titleKey;
  final String bodyKey;
  final String confirmKey;

  const ConfirmDialog({
    super.key,
    required this.titleKey,
    required this.bodyKey,
    required this.confirmKey,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.allCard),
      title: Text(
        titleKey.tr(),
        style: AppTheme.display(AppFontSizes.cardTitle),
      ),
      content: Text(
        bodyKey.tr(),
        style: AppTheme.body(
          AppFontSizes.body,
          color: AppColors.muted,
          height: AppRatios.lineHeightParagraph,
        ),
      ),
      actions: [
        DialogAction(
          labelKey: LocaleKeys.common_cancel,
          onTap: () => context.pop(false),
        ),
        DialogAction(
          labelKey: confirmKey,
          danger: true,
          onTap: () => context.pop(true),
        ),
      ],
    );
  }
}
