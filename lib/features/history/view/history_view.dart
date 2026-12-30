import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/router/app_routes.dart';
import '../../../product/models/history_entry.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';
import '../widget/history_empty.dart';
import '../widget/history_filter_row.dart';
import '../widget/history_header.dart';
import '../widget/history_nav_bar.dart';
import '../widget/history_swipe_delete.dart';
import '../widget/history_sync_warning.dart';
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
                  HistoryHeader(count: state.items.length),
                  const SizedBox(height: AppSizes.huge),
                  HistoryFilterRow(state: state),
                  if (state.errorMessage case final message?)
                    HistorySyncWarning(message: message),
                  const SizedBox(height: AppSizes.huge),
                  Expanded(
                    child: shown.isEmpty
                        ? HistoryEmpty(textKey: state.emptyKey)
                        : ListView.separated(
                            itemCount: shown.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSizes.l),
                            itemBuilder: (context, index) => HistorySwipeDelete(
                              entry: shown[index],
                              child: HistoryTile(
                                entry: shown[index],
                                highlight: index == 0,
                                onTap: () => _open(context, shown[index]),
                              ),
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
