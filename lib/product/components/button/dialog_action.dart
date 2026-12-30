import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';

/// Onay pencerelerinin metin düğmesi; [danger] silme gibi işlemler için.
final class DialogAction extends StatelessWidget {
  final String labelKey;
  final VoidCallback onTap;
  final bool danger;

  const DialogAction({
    super.key,
    required this.labelKey,
    required this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        labelKey.tr(),
        style: AppTheme.body(
          AppFontSizes.label,
          weight: FontWeight.w700,
          color: danger ? AppColors.amberInk : AppColors.violet,
        ),
      ),
    );
  }
}
