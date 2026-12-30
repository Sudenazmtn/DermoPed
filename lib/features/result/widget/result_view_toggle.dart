import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/selector/choice_pill.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/result_cubit.dart';
import '../cubit/result_state.dart';

/// Fotoğraf / Isı haritası seçici.
final class ResultViewToggle extends StatelessWidget {
  const ResultViewToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResultCubit>();
    return Container(
      padding: AppPaddings.allXS,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.allToggle,
      ),
      child: BlocSelector<ResultCubit, ResultState, bool>(
        selector: (state) => state.showHeat,
        builder: (context, heat) => Row(
          children: [
            Expanded(
              child: ChoicePill(
                label: LocaleKeys.result_photo.tr(),
                active: !heat,
                onTap: cubit.showPhoto,
              ),
            ),
            const SizedBox(width: AppSizes.xs),
            Expanded(
              child: ChoicePill(
                label: LocaleKeys.result_heatmap.tr(),
                active: heat,
                onTap: cubit.showHeatmap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
