import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/surface/app_card.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/app_user.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Kullanıcının adı ve e-postası; misafirde kısa açıklama.
final class AccountCard extends StatelessWidget {
  final AppUser? user;

  const AccountCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final user = this.user;
    return AppCard(
      color: AppColors.violet,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            user?.name ?? LocaleKeys.account_guestTitle.tr(),
            style: AppTheme.display(
              AppFontSizes.sectionTitle,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: AppSizes.s),
          Text(
            user?.email ?? LocaleKeys.account_guestBody.tr(),
            style: AppTheme.body(
              AppFontSizes.body,
              color: AppColors.violetTint,
            ),
          ),
        ],
      ),
    );
  }
}
