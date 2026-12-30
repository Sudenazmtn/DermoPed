import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/history_entry.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/history_cubit.dart';

/// Satırı sola kaydırınca taramayı siler. Ekran okuyucu için aynı işlem
/// "Sil" eylemi olarak da sunulur.
final class HistorySwipeDelete extends StatelessWidget {
  final HistoryEntry entry;
  final Widget child;

  const HistorySwipeDelete({
    super.key,
    required this.entry,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HistoryCubit>();
    void remove() => cubit.remove(entry.result);
    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: LocaleKeys.common_delete.tr()): remove,
      },
      child: Dismissible(
        key: ValueKey(entry.id),
        direction: DismissDirection.endToStart,
        background: const _DeleteBackground(),
        onDismissed: (_) => remove(),
        child: child,
      ),
    );
  }
}

final class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: AppPaddings.horizontalMega,
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: AppRadius.allTile,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.delete_outline,
            size: AppIconSizes.large,
            color: AppColors.amberInk,
          ),
          const SizedBox(width: AppSizes.s),
          Text(
            LocaleKeys.common_delete.tr(),
            style: AppTheme.body(
              AppFontSizes.label,
              weight: FontWeight.w700,
              color: AppColors.amberInk,
            ),
          ),
        ],
      ),
    );
  }
}
