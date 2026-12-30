import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../init/localization/locale_keys.g.dart';
import '../../init/theme/app_theme.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_font_sizes.dart';
import '../../utils/constants/app_icon_sizes.dart';
import '../../utils/constants/app_paddings.dart';
import '../../utils/constants/app_radius.dart';

/// Beyaz, yuvarlak köşeli yazı alanı. [onToggleObscure] verilirse şifre
/// göster / gizle düğmesi çıkar.
final class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelKey;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscure;
  final VoidCallback? onToggleObscure;
  final VoidCallback? onSubmitted;

  const AppTextField({
    super.key,
    required this.controller,
    required this.labelKey,
    required this.icon,
    this.keyboardType,
    this.obscure = false,
    this.onToggleObscure,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final submit = onSubmitted;
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      textInputAction: submit == null
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: submit == null ? null : (_) => submit(),
      style: AppTheme.body(AppFontSizes.label, weight: FontWeight.w600),
      decoration: InputDecoration(
        labelText: labelKey.tr(),
        labelStyle: AppTheme.body(AppFontSizes.body, color: AppColors.muted),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: AppPaddings.allXXXL,
        prefixIcon: Icon(
          icon,
          size: AppIconSizes.large,
          color: AppColors.muted,
        ),
        suffixIcon: onToggleObscure == null
            ? null
            : IconButton(
                tooltip:
                    (obscure
                            ? LocaleKeys.auth_showPassword
                            : LocaleKeys.auth_hidePassword)
                        .tr(),
                icon: Icon(
                  obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: AppIconSizes.large,
                  color: AppColors.muted,
                ),
                onPressed: onToggleObscure,
              ),
        enabledBorder: _border(AppColors.transparent),
        focusedBorder: _border(AppColors.violet),
      ),
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: AppRadius.allCard,
    borderSide: BorderSide(color: color),
  );
}
