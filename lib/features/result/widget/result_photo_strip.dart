import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/result_cubit.dart';
import '../cubit/result_state.dart';

/// Taramadaki bütün fotoğraflar; dokunulan büyük gösterilir.
final class ResultPhotoStrip extends StatelessWidget {
  final List<Uint8List> photos;

  const ResultPhotoStrip({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResultCubit>();
    return BlocSelector<ResultCubit, ResultState, int>(
      selector: (state) => state.photoIndex,
      builder: (context, selected) => Wrap(
        spacing: AppSizes.l,
        children: [
          for (final (index, photo) in photos.indexed)
            _Thumb(
              bytes: photo,
              label: LocaleKeys.result_photoNumber.tr(args: ['${index + 1}']),
              selected: index == selected,
              onTap: () => cubit.selectPhoto(index),
            ),
        ],
      ),
    );
  }
}

final class _Thumb extends StatelessWidget {
  final Uint8List bytes;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Thumb({
    required this.bytes,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: InkWell(
        borderRadius: AppRadius.allSmall,
        onTap: onTap,
        child: Container(
          width: AppSizes.thumb,
          height: AppSizes.thumb,
          padding: const EdgeInsets.all(AppSizes.xxs),
          decoration: BoxDecoration(
            color: selected ? AppColors.violet : AppColors.transparent,
            borderRadius: AppRadius.allSmall,
          ),
          child: ClipRRect(
            borderRadius: AppRadius.allTiny,
            child: Image.memory(bytes, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
