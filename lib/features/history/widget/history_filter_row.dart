import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/selector/choice_pill.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../../product/utils/enums/history_filter.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';

/// Tümü · Bu hafta · Kaydedilenler; her biri kaç tarama göstereceğini yazar.
final class HistoryFilterRow extends StatelessWidget {
  final HistoryState state;

  const HistoryFilterRow({super.key, required this.state});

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
            label: LocaleKeys.history_filterLabel.tr(
              args: [_labels[f]!.tr(), '${state.entriesFor(f).length}'],
            ),
            active: state.filter == f,
            inactiveBackground: AppColors.white,
            radius: AppRadius.toggle,
            onTap: () => cubit.setFilter(f),
          ),
      ],
    );
  }
}
