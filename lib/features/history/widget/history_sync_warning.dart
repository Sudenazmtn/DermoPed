import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';

/// Geçmiş hesapla eşitlenemediğinde filtrelerin altında çıkan uyarı.
final class HistorySyncWarning extends StatelessWidget {
  final String message;

  const HistorySyncWarning({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.topXL,
      child: Text(
        LocaleKeys.history_syncFailed.tr(args: [message]),
        style: AppTheme.body(
          AppFontSizes.small,
          color: AppColors.amberInk,
          weight: FontWeight.w600,
        ),
      ),
    );
  }
}
