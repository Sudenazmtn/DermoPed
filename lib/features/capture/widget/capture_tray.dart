import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/pill_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/capture_cubit.dart';
import '../cubit/capture_state.dart';
import 'capture_thumb.dart';
import 'capture_tip.dart';

/// Fotoğraf yokken çekim ipucu; varken küçük resimler ve "Analiz et" butonu.
final class CaptureTray extends StatelessWidget {
  const CaptureTray({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CaptureCubit, CaptureState>(
      builder: (context, state) {
        if (!state.hasPhotos) return const CaptureTip();
        final cubit = context.read<CaptureCubit>();
        final busy = state.status.isLoading;
        return Column(
          children: [
            Row(
              children: [
                for (final (index, photo) in state.photos.indexed) ...[
                  CaptureThumb(
                    bytes: photo,
                    onRemove: busy ? null : () => cubit.removePhoto(index),
                  ),
                  const SizedBox(width: AppSizes.l),
                ],
                Expanded(
                  child: Text(
                    (state.canAddPhoto
                            ? LocaleKeys.capture_addMore
                            : LocaleKeys.capture_full)
                        .tr(args: ['${AppConstants.maxPhotos}']),
                    style: AppTheme.body(
                      AppFontSizes.small,
                      color: AppColors.darkText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.xl),
            PillButton(
              label: LocaleKeys.capture_analyze.tr(
                args: ['${state.photos.length}'],
              ),
              background: AppColors.lime,
              foreground: AppColors.ink,
              height: AppSizes.buttonCompact,
              onTap: busy ? null : cubit.analyze,
            ),
          ],
        );
      },
    );
  }
}
