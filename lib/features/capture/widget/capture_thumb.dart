import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// Analize eklenen fotoğrafın küçük resmi; dokununca listeden çıkar.
final class CaptureThumb extends StatelessWidget {
  final Uint8List bytes;
  final VoidCallback? onRemove;

  const CaptureThumb({super.key, required this.bytes, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: LocaleKeys.capture_remove.tr(),
      child: InkWell(
        borderRadius: AppRadius.allTiny,
        onTap: onRemove,
        child: ClipRRect(
          borderRadius: AppRadius.allTiny,
          child: SizedBox.square(
            dimension: AppSizes.thumb,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.memory(bytes, fit: BoxFit.cover),
                const Align(
                  alignment: Alignment.topRight,
                  child: ColoredBox(
                    color: AppColors.darkOverlay,
                    child: Icon(
                      Icons.close,
                      size: AppIconSizes.chip,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
