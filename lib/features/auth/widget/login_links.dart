import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/pill_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/login_cubit.dart';

/// Misafir girişi · giriş / kayıt arası geçiş · şifremi unuttum.
final class LoginLinks extends StatelessWidget {
  final bool isRegister;
  final bool busy;
  final VoidCallback onForgot;

  const LoginLinks({
    super.key,
    required this.isRegister,
    required this.busy,
    required this.onForgot,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    return Column(
      children: [
        PillButton(
          label: LocaleKeys.auth_guest.tr(),
          background: AppColors.white,
          foreground: AppColors.ink,
          height: AppSizes.buttonCompact,
          fontSize: AppFontSizes.bodyLarge,
          onTap: busy ? null : cubit.continueAsGuest,
        ),
        const SizedBox(height: AppSizes.m),
        _Link(
          textKey: isRegister
              ? LocaleKeys.auth_toSignIn
              : LocaleKeys.auth_toRegister,
          onTap: busy ? null : cubit.toggleForm,
        ),
        if (!isRegister)
          _Link(textKey: LocaleKeys.auth_forgot, onTap: busy ? null : onForgot),
      ],
    );
  }
}

final class _Link extends StatelessWidget {
  final String textKey;
  final VoidCallback? onTap;

  const _Link({required this.textKey, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PillButton(
      label: textKey.tr(),
      background: AppColors.transparent,
      foreground: AppColors.violet,
      height: AppSizes.touch,
      fontSize: AppFontSizes.body,
      onTap: onTap,
    );
  }
}
