import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/display/sticker.dart';
import '../../../product/data/conditions.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/history_entry.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_icon_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../../product/utils/formatters/scan_date_format.dart';

/// Geçmiş listesindeki bir satır. Tamamlanmayan taramada küçük resim yerine
/// uyarı ikonu ve "Tekrar çek" gösterilir.
final class HistoryTile extends StatelessWidget {
  final HistoryEntry entry;
  final bool highlight;
  final VoidCallback onTap;

  const HistoryTile({
    super.key,
    required this.entry,
    required this.highlight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final result = entry.result;
    final done = entry.completed;
    final best = result.best;
    final day = ScanDateFormat.day(result.time);
    final detail = done
        ? ScanDateFormat.clock(result.time)
        : result.quality.issueKey.tr();
    return Material(
      color: AppColors.white,
      borderRadius: AppRadius.allTile,
      child: InkWell(
        borderRadius: AppRadius.allTile,
        onTap: onTap,
        child: Padding(
          padding: AppPaddings.allXL,
          child: Row(
            children: [
              done ? _Thumb(entry: entry) : const _WarningThumb(),
              const SizedBox(width: AppSizes.xxl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      done
                          ? conditionOf(best.key).name
                          : LocaleKeys.history_incomplete.tr(),
                      style: AppTheme.body(
                        AppFontSizes.label,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSizes.xxs),
                    Text(
                      '$day · $detail',
                      style: AppTheme.body(
                        AppFontSizes.small,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              if (entry.saved) ...[
                Icon(
                  Icons.bookmark,
                  size: AppIconSizes.standard,
                  color: AppColors.violet,
                  semanticLabel: LocaleKeys.common_saved.tr(),
                ),
                const SizedBox(width: AppSizes.m),
              ],
              if (done)
                Sticker(
                  best.percent,
                  background: highlight
                      ? AppColors.violet
                      : AppColors.violetSoft,
                  foreground: highlight ? AppColors.white : AppColors.violet,
                )
              else
                Text(
                  LocaleKeys.history_retake.tr(),
                  style: AppTheme.body(
                    AppFontSizes.small,
                    weight: FontWeight.w700,
                    color: AppColors.violet,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _Thumb extends StatelessWidget {
  final HistoryEntry entry;

  const _Thumb({required this.entry});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.allChip,
      child: Image.memory(
        entry.result.imageBytes,
        width: AppSizes.thumb,
        height: AppSizes.thumb,
        fit: BoxFit.cover,
      ),
    );
  }
}

final class _WarningThumb extends StatelessWidget {
  const _WarningThumb();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.thumb,
      height: AppSizes.thumb,
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: AppRadius.allChip,
      ),
      child: const Icon(
        Icons.error_outline,
        size: AppIconSizes.large,
        color: AppColors.amberInk,
      ),
    );
  }
}
