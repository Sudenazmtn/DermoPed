import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/legal_texts.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_ratios.dart';
import '../../utils/constants/app_sizes.dart';

/// Hukuki metni alttan açılan, kaydırılabilir sayfada gösterir.
final class LegalSheet extends StatelessWidget {
  final LegalText text;

  const LegalSheet({super.key, required this.text});

  static Future<void> show(BuildContext context, LegalText text) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        backgroundColor: AppColors.bg,
        builder: (_) => LegalSheet(text: text),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: AppPaddings.screen + AppPaddings.bottomMega,
      children: [
        Text(
          text.titleKey.tr(),
          style: AppTheme.display(AppFontSizes.sectionTitle),
        ),
        for (final (titleKey, bodyKey) in text.sections) ...[
          const SizedBox(height: AppSizes.huge),
          Text(
            titleKey.tr(),
            style: AppTheme.body(
              AppFontSizes.bodyLarge,
              weight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            bodyKey.tr(),
            style: AppTheme.body(
              AppFontSizes.body,
              color: AppColors.muted,
              height: AppRatios.lineHeightParagraph,
            ),
          ),
        ],
      ],
    );
  }
}
