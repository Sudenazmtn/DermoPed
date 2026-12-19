import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../product/components/button/round_icon_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../cubit/history_cubit.dart';

/// Bütün geçmişi silmeden önce onay ister.
final class HistoryClearButton extends StatelessWidget {
  const HistoryClearButton({super.key});

  Future<void> _confirm(BuildContext context) async {
    final cubit = context.read<HistoryCubit>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => const _ClearDialog(),
    );
    if (ok ?? false) cubit.clear();
  }

  @override
  Widget build(BuildContext context) {
    return RoundIconButton(
      icon: Icons.delete_outline,
      tooltip: LocaleKeys.history_clearTooltip.tr(),
      onTap: () => _confirm(context),
    );
  }
}

final class _ClearDialog extends StatelessWidget {
  const _ClearDialog();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.allCard),
      title: Text(
        LocaleKeys.history_clearTitle.tr(),
        style: AppTheme.display(AppFontSizes.cardTitle),
      ),
      content: Text(
        LocaleKeys.history_clearBody.tr(),
        style: AppTheme.body(
          AppFontSizes.body,
          color: AppColors.muted,
          height: AppRatios.lineHeightParagraph,
        ),
      ),
      actions: [
        _DialogAction(
          labelKey: LocaleKeys.common_cancel,
          color: AppColors.violet,
          onTap: () => context.pop(false),
        ),
        _DialogAction(
          labelKey: LocaleKeys.common_delete,
          color: AppColors.amberInk,
          onTap: () => context.pop(true),
        ),
      ],
    );
  }
}

final class _DialogAction extends StatelessWidget {
  final String labelKey;
  final Color color;
  final VoidCallback onTap;

  const _DialogAction({
    required this.labelKey,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        labelKey.tr(),
        style: AppTheme.body(
          AppFontSizes.label,
          weight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
