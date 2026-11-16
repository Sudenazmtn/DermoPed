import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../product/components/button/square_icon_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/capture_cubit.dart';
import '../cubit/capture_state.dart';

/// Galeri · deklanşör · kamera çevir.
final class CaptureControls extends StatelessWidget {
  const CaptureControls({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CaptureCubit>();
    return Padding(
      padding: AppPaddings.horizontalXL,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SquareIconButton(
            icon: Icons.photo_library_outlined,
            tooltip: LocaleKeys.capture_gallery.tr(),
            onTap: () => cubit.pick(ImageSource.gallery),
          ),
          _Shutter(onTap: () => cubit.pick(ImageSource.camera)),
          BlocSelector<CaptureCubit, CaptureState, bool>(
            selector: (state) => state.frontCamera,
            builder: (context, front) => SquareIconButton(
              icon: Icons.flip_camera_ios_outlined,
              tooltip:
                  (front
                          ? LocaleKeys.capture_toRear
                          : LocaleKeys.capture_toFront)
                      .tr(),
              onTap: cubit.toggleCamera,
            ),
          ),
        ],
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
