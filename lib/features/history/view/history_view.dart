import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/components/display/sticker.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/history_entry.dart';
import '../../../product/utils/constants/app_angles.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';
import '../widget/history_empty.dart';
import '../widget/history_filter_row.dart';
import '../widget/history_nav_bar.dart';
import '../widget/history_tile.dart';

/// 6 · Geçmiş
final class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  void _open(BuildContext context, HistoryEntry entry) {
    if (entry.completed) {
      ResultRoute($extra: entry.result).push<void>(context);
    } else {
      QualityRoute($extra: entry.result, fromHistory: true).push<void>(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPaddings.screen + AppPaddings.bottomGiant,
          child: BlocBuilder<HistoryCubit, HistoryState>(
            builder: (context, state) {
              final shown = state.filtered();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          LocaleKeys.history_title.tr(),
                          style: AppTheme.display(
                            AppFontSizes.pageTitle,
                            letterSpacing: AppRatios.letterSpacingHero,
                          ),
                        ),
                      ),
                      Sticker(
                        LocaleKeys.history_count.tr(
                          args: ['${state.items.length}'],
                        ),
                        degrees: AppAngles.tiltRightSoft,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.huge),
                  HistoryFilterRow(selected: state.filter),
                  const SizedBox(height: AppSizes.huge),
                  Expanded(
                    child: shown.isEmpty
                        ? HistoryEmpty(textKey: state.emptyKey)
                        : ListView.separated(
                            itemCount: shown.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSizes.l),
                            itemBuilder: (context, index) => HistoryTile(
                              entry: shown[index],
                              highlight: index == 0,
                              onTap: () => _open(context, shown[index]),
                            ),
                          ),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  const HistoryNavBar(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
