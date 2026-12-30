import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';

/// Kayıttaki açık rıza kutusu; hiçbir zaman önceden işaretli gelmez.
final class ConsentCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const ConsentCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    return CheckboxListTile(
      value: value,
      onChanged: change == null ? null : (checked) => change(checked ?? false),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.violet,
      title: Text(
        LocaleKeys.auth_consentCheck.tr(),
        style: AppTheme.body(AppFontSizes.body),
      ),
    );
  }
}
