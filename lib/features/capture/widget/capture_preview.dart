import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/components/display/scan_frame.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/capture_cubit.dart';
import '../cubit/capture_state.dart';
import 'capture_quality_chips.dart';

/// Kamera ekranındaki büyük önizleme alanı. Son çekilen fotoğrafı, köşe
/// çerçevesini ve (analiz bittiyse) Işık / Netlik / Kontrast durumunu gösterir.
final class CapturePreview extends StatelessWidget {
  const CapturePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CaptureCubit, CaptureState>(
      builder: (context, state) {
        final last = state.last;
        final busy = state.status.isLoading;
        return ClipRRect(
          borderRadius: AppRadius.allPanel,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (last != null)
                Image.memory(last.imageBytes, fit: BoxFit.cover)
              else
                const ColoredBox(color: AppColors.darkCard),
              const Center(
                child: ScanFrame(
                  width: AppSizes.captureFrameWidth,
                  height: AppSizes.captureFrameHeight,
                  corner: AppSizes.frameCornerLarge,
                  radius: AppRadius.tiny,
                ),
              ),
              Positioned(
                left: AppSizes.zero,
                right: AppSizes.zero,
                top: AppSizes.huge,
                child: Center(
                  child: _OverlayPill(
                    (busy
                            ? LocaleKeys.capture_analyzing
                            : LocaleKeys.capture_hint)
                        .tr(),
                  ),
                ),
              ),
              if (busy)
                const Center(
                  child: CircularProgressIndicator(color: AppColors.lime),
                ),
              if (last != null && !busy)
                Positioned(
                  left: AppSizes.xxl,
                  right: AppSizes.xxl,
                  bottom: AppSizes.xxl,
                  child: CaptureQualityChips(quality: last.quality),
                ),
            ],
          ),
        );
      },
    );
  }
}

final class _OverlayPill extends StatelessWidget {
  final String text;

  const _OverlayPill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.horizontalXXL + AppPaddings.verticalM,
      decoration: BoxDecoration(
        color: AppColors.darkOverlay,
        borderRadius: AppRadius.allFull,
      ),
      child: Text(
        text,
        style: AppTheme.body(
          AppFontSizes.small,
          color: AppColors.white,
          weight: FontWeight.w600,
          height: AppRatios.lineHeightLabel,
        ),
      ),
    );
  }
}
