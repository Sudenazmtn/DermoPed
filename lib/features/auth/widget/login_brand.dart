import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/brand_logo.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Giriş ekranının üstündeki logo ve ad.
final class LoginBrand extends StatelessWidget {
  const LoginBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.touch,
      child: Row(
        children: [
          const BrandLogo(),
          const SizedBox(width: AppSizes.m),
          Text(
            LocaleKeys.home_brand.tr(),
            style: AppTheme.display(AppFontSizes.brand),
          ),
        ],
      ),
    );
  }
}
