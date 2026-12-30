import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/round_icon_button.dart';
import '../../../product/components/feedback/confirm_dialog.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../cubit/history_cubit.dart';

/// Bütün geçmişi silmeden önce onay ister.
final class HistoryClearButton extends StatelessWidget {
  const HistoryClearButton({super.key});

  Future<void> _confirm(BuildContext context) async {
    final cubit = context.read<HistoryCubit>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => const ConfirmDialog(
        titleKey: LocaleKeys.history_clearTitle,
        bodyKey: LocaleKeys.history_clearBody,
        confirmKey: LocaleKeys.common_delete,
      ),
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
