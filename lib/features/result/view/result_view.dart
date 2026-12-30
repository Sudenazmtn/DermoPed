import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/app_bar/screen_header.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/result_cubit.dart';
import '../widget/not_a_diagnosis.dart';
import '../widget/result_actions.dart';
import '../widget/result_image.dart';
import '../widget/result_photo_strip.dart';
import '../widget/result_view_toggle.dart';
import '../widget/scores_card.dart';
import '../widget/uncertain_notice.dart';

/// 4 · Sonuç + ısı haritası
final class ResultView extends StatelessWidget {
  final ScanResult result;

  const ResultView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ResultCubit(hasHeatmap: result.hasHeatmap),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: AppPaddings.screen + AppPaddings.bottomMega,
            children: [
              const ScreenHeader(titleKey: LocaleKeys.result_title),
              const SizedBox(height: AppSizes.huge),
              ResultImage(result: result),
              if (result.extraImages.isNotEmpty) ...[
                const SizedBox(height: AppSizes.xl),
                ResultPhotoStrip(photos: result.photos),
              ],
              if (result.hasHeatmap) ...[
                const SizedBox(height: AppSizes.huge),
                const ResultViewToggle(),
              ],
              if (result.isUncertain) ...[
                const SizedBox(height: AppSizes.huge),
                const UncertainNotice(),
              ],
              const SizedBox(height: AppSizes.huge),
              ScoresCard(result: result),
              const SizedBox(height: AppSizes.huge),
              const NotADiagnosis(),
              const SizedBox(height: AppSizes.huge),
              ResultActions(result: result),
            ],
          ),
        ),
      ),
    );
  }
}
