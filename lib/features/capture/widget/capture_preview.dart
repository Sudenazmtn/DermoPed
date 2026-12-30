import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/scan_frame.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/camera_cubit.dart';
import '../cubit/capture_cubit.dart';
import 'capture_quality_chips.dart';
import 'live_camera.dart';

/// Kamera ekranındaki büyük alan. Yeni fotoğraf eklenebiliyorken canlı kamerayı
/// ve çerçeveyi; kamera kapalıysa, sınır dolduysa ya da analiz sürüyorsa son
/// fotoğrafı gösterir.
final class CapturePreview extends StatelessWidget {
  const CapturePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final camera = context.watch<CameraCubit>().state;
    final state = context.watch<CaptureCubit>().state;
    final busy = state.status.isLoading;
    final last = state.hasPhotos ? null : state.last;
    final image = state.photos.lastOrNull ?? last?.imageBytes;
    final controller = busy || !state.canAddPhoto ? null : camera.controller;
    final message = busy
        ? LocaleKeys.capture_analyzing.tr()
        : controller != null
        ? LocaleKeys.capture_hint.tr()
        : camera.status.isLoading && state.canAddPhoto
        ? LocaleKeys.capture_opening.tr()
        : image == null
        ? camera.errorMessage
        : null;
    return ClipRRect(
      borderRadius: AppRadius.allPanel,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (controller != null)
            LiveCamera(controller: controller)
          else if (image != null)
            Image.memory(image, fit: BoxFit.cover)
          else
            const ColoredBox(color: AppColors.darkCard),
          if (controller != null)
            const Center(
              child: ScanFrame(
                width: AppSizes.captureFrame,
                height: AppSizes.captureFrame,
                corner: AppSizes.frameCornerLarge,
                radius: AppRadius.tiny,
              ),
            ),
          if (message != null)
            Positioned(
              left: AppSizes.xxl,
              right: AppSizes.xxl,
              top: AppSizes.huge,
              child: Center(child: _OverlayPill(message)),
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
        textAlign: TextAlign.center,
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
