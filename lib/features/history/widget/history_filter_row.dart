import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/components/selector/choice_pill.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../../product/utils/enums/history_filter.dart';
import '../cubit/history_cubit.dart';

/// Tümü · Bu hafta · Kaydedilenler.
final class HistoryFilterRow extends StatelessWidget {
  final HistoryFilter selected;

  const HistoryFilterRow({super.key, required this.selected});

  static const Map<HistoryFilter, String> _labels = {
    HistoryFilter.all: LocaleKeys.history_all,
    HistoryFilter.week: LocaleKeys.history_week,
    HistoryFilter.saved: LocaleKeys.history_savedFilter,
  };

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HistoryCubit>();
    return Wrap(
      spacing: AppSizes.m,
      runSpacing: AppSizes.m,
      children: [
        for (final f in HistoryFilter.values)
          ChoicePill(
            label: _labels[f]!.tr(),
            active: selected == f,
            inactiveBackground: AppColors.white,
            radius: AppRadius.toggle,
            onTap: () => cubit.setFilter(f),
          ),
      ],
    );
  }
}
