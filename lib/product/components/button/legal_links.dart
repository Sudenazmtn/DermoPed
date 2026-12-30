import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/legal_texts.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../feedback/legal_sheet.dart';

/// Aydınlatma metni · Açık rıza metni bağlantıları (kayıt formu ve Hesabım).
final class LegalLinks extends StatelessWidget {
  const LegalLinks({super.key});

  static const List<LegalText> _texts = [LegalText.notice, LegalText.consent];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (final text in _texts)
          TextButton(
            onPressed: () => LegalSheet.show(context, text),
            child: Text(
              text.titleKey.tr(),
              style: AppTheme.body(
                AppFontSizes.small,
                color: AppColors.violet,
                weight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}
