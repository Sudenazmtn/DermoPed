import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/legal_links.dart';
import '../../../product/components/button/pill_button.dart';
import '../../../product/components/feedback/confirm_dialog.dart';
import '../../../product/components/selector/consent_tile.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/models/app_user.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/account_cubit.dart';
import 'delete_account_dialog.dart';

/// Saklama onayı · çıkış (misafirde giriş) · hesabı sil.
final class AccountActions extends StatelessWidget {
  final AppUser? user;

  const AccountActions({super.key, required this.user});

  /// Onay kapatılınca hesaptaki taramalar silinir; önce sorulur.
  Future<void> _changeConsent(BuildContext context, bool value) async {
    final cubit = context.read<AccountCubit>();
    if (!value) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (_) => const ConfirmDialog(
          titleKey: LocaleKeys.account_withdrawTitle,
          bodyKey: LocaleKeys.account_withdrawBody,
          confirmKey: LocaleKeys.account_withdraw,
        ),
      );
      if (ok != true) return;
    }
    await cubit.setStoreScans(value);
  }

  Future<void> _delete(BuildContext context) async {
    final cubit = context.read<AccountCubit>();
    final password = await showDialog<String>(
      context: context,
      builder: (_) => const DeleteAccountDialog(),
    );
    if (password != null) await cubit.deleteAccount(password);
  }

  @override
  Widget build(BuildContext context) {
    final user = this.user;
    final cubit = context.read<AccountCubit>();
    final busy = context.watch<AccountCubit>().state.status.isLoading;
    return Column(
      children: [
        if (user != null) ...[
          ConsentTile(
            value: user.storeScans,
            onChanged: busy ? null : (value) => _changeConsent(context, value),
          ),
          const LegalLinks(),
          const SizedBox(height: AppSizes.huge),
        ],
        PillButton(
          label:
              (busy
                      ? LocaleKeys.auth_wait
                      : user == null
                      ? LocaleKeys.account_toSignIn
                      : LocaleKeys.account_signOut)
                  .tr(),
          onTap: busy ? null : cubit.signOut,
        ),
        if (user != null) ...[
          const SizedBox(height: AppSizes.l),
          PillButton(
            label: LocaleKeys.account_delete.tr(),
            background: AppColors.transparent,
            foreground: AppColors.amberInk,
            height: AppSizes.buttonCompact,
            fontSize: AppFontSizes.bodyLarge,
            onTap: busy ? null : () => _delete(context),
          ),
        ],
      ],
    );
  }
}
