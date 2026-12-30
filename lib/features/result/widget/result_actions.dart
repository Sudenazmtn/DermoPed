import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/pill_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../history/cubit/history_cubit.dart';
import '../../history/cubit/history_state.dart';

/// Kaydet · Yeni tarama.
final class ResultActions extends StatelessWidget {
  final ScanResult result;

  const ResultActions({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: AppRatios.saveFlex,
          child: BlocSelector<HistoryCubit, HistoryState, bool>(
            selector: (state) => state.isSaved(result),
            builder: (context, saved) => PillButton(
              label: (saved ? LocaleKeys.common_saved : LocaleKeys.common_save)
                  .tr(),
              icon: saved ? Icons.bookmark : null,
              background: AppColors.white,
              foreground: AppColors.ink,
              height: AppSizes.button,
              fontSize: AppFontSizes.bodyLarge,
              onTap: () => context.read<HistoryCubit>().toggleSaved(result),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.l),
        Expanded(
          flex: AppRatios.newScanFlex,
          child: PillButton(
            label: LocaleKeys.common_newScan.tr(),
            height: AppSizes.button,
            fontSize: AppFontSizes.bodyLarge,
            onTap: () => const CaptureRoute().go(context),
          ),
        ),
      ],
    );
  }
}
