import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/square_icon_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/camera_cubit.dart';
import '../cubit/camera_state.dart';
import '../cubit/capture_cubit.dart';

/// Galeri · deklanşör · kamera çevir.
final class CaptureControls extends StatelessWidget {
  const CaptureControls({super.key});

  /// Canlı kamera açılamadıysa telefonun kendi kamera uygulaması denenir.
  void _shoot(BuildContext context, CameraState camera) {
    final capture = context.read<CaptureCubit>();
    final controller = camera.controller;
    if (controller != null) {
      final viewport = context.read<CameraCubit>().viewport;
      capture.shoot(controller, viewport: viewport);
    } else if (camera.status.isFailure) {
      capture.pick(ImageSource.camera, front: camera.front);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.horizontalXL,
      child: BlocBuilder<CameraCubit, CameraState>(
        builder: (context, camera) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SquareIconButton(
              icon: Icons.photo_library_outlined,
              tooltip: LocaleKeys.capture_gallery.tr(),
              onTap: () =>
                  context.read<CaptureCubit>().pick(ImageSource.gallery),
            ),
            _Shutter(onTap: () => _shoot(context, camera)),
            Visibility.maintain(
              visible: camera.canSwitch,
              child: SquareIconButton(
                icon: Icons.flip_camera_ios_outlined,
                tooltip:
                    (camera.front
                            ? LocaleKeys.capture_toRear
                            : LocaleKeys.capture_toFront)
                        .tr(),
                onTap: context.read<CameraCubit>().toggle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _Shutter extends StatelessWidget {
  final VoidCallback onTap;

  const _Shutter({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: LocaleKeys.capture_shutter.tr(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: AppSizes.shutter,
          height: AppSizes.shutter,
          padding: const EdgeInsets.all(AppSizes.shutterPadding),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white,
              width: AppSizes.shutterBorder,
            ),
          ),
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.lime,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
