import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/dialog_action.dart';
import '../../../product/components/input/app_text_field.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Hesap silinmeden önce şifre ister; onaylanınca şifreyi döner.
final class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

final class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _confirm() {
    if (_password.text.isNotEmpty) context.pop(_password.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.bg,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.allCard),
      title: Text(
        LocaleKeys.account_deleteTitle.tr(),
        style: AppTheme.display(AppFontSizes.cardTitle),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            LocaleKeys.account_deleteBody.tr(),
            style: AppTheme.body(
              AppFontSizes.body,
              color: AppColors.muted,
              height: AppRatios.lineHeightParagraph,
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          AppTextField(
            controller: _password,
            labelKey: LocaleKeys.auth_password,
            icon: Icons.lock_outline,
            obscure: true,
            onSubmitted: _confirm,
          ),
        ],
      ),
      actions: [
        DialogAction(
          labelKey: LocaleKeys.common_cancel,
          onTap: () => context.pop(),
        ),
        DialogAction(
          labelKey: LocaleKeys.common_delete,
          danger: true,
          onTap: _confirm,
        ),
      ],
    );
  }
}
