import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';

/// Boş liste mesajı.
final class HistoryEmpty extends StatelessWidget {
  final String textKey;

  const HistoryEmpty({super.key, required this.textKey});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        textKey.tr(),
        textAlign: TextAlign.center,
        style: AppTheme.body(AppFontSizes.bodyLarge, color: AppColors.muted),
      ),
    );
  }
}
