import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_radius.dart';
import '../../utils/constants/app_sizes.dart';
import '../surface/app_card.dart';

/// Taramaların hesapta saklanmasına onay (kayıt formu ve Hesabım).
final class ConsentTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const ConsentTile({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: AppPaddings.allXXXL,
      radius: AppRadius.allTile,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.auth_consentTitle.tr(),
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    weight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSizes.xs),
                Text(
                  LocaleKeys.auth_consentBody.tr(),
                  style: AppTheme.body(
                    AppFontSizes.small,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.m),
          Switch(
            value: value,
            activeTrackColor: AppColors.violet,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
