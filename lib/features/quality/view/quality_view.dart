import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/app_bar/screen_header.dart';
import '../../../product/components/button/pill_button.dart';
import '../../../product/components/display/sticker.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_angles.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../history/cubit/history_cubit.dart';
import '../widget/quality_rows_card.dart';

/// 3 · Kalite kontrolü (fotoğraf bulanık / karanlık / düşük kontrastlıysa açılır)
final class QualityView extends StatelessWidget {
  final ScanResult result;

  /// Geçmişteki "Tamamlanmadı" satırından açıldıysa true: "Yeniden çek"
  /// geçmişe değil kamera ekranına götürür.
  final bool fromHistory;

  const QualityView({
    super.key,
    required this.result,
    this.fromHistory = false,
  });

  void _retake(BuildContext context) {
    if (fromHistory) {
      const CaptureRoute().pushReplacement(context);
    } else {
      context.pop();
    }
  }

  void _continue(BuildContext context) {
    context.read<HistoryCubit>().complete(result);
    ResultRoute($extra: result).pushReplacement(context);
  }

  @override
  Widget build(BuildContext context) {
    final q = result.quality;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPaddings.screen + AppPaddings.bottomGiant,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(titleKey: LocaleKeys.quality_title),
              const SizedBox(height: AppSizes.giant),
              Expanded(
                child: ClipRRect(
                  borderRadius: AppRadius.allImage,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.memory(result.imageBytes, fit: BoxFit.cover),
                      Positioned(
                        left: AppSizes.xxl,
                        top: AppSizes.xxl,
                        child: Sticker(
                          q.badgeKey.tr(),
                          background: AppColors.amber,
                          degrees: AppAngles.tiltLeftSoft,
                          icon: Icons.error_outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.giant),
              Text(
                q.headlineKey.tr(),
                style: AppTheme.display(
                  AppFontSizes.headline,
                  letterSpacing: AppRatios.letterSpacingHeadline,
                ),
              ),
              const SizedBox(height: AppSizes.m),
              Text(
                q.detailKey.tr(),
                style: AppTheme.body(
                  AppFontSizes.bodyLarge,
                  color: AppColors.muted,
                  height: AppRatios.lineHeightParagraph,
                ),
              ),
              const SizedBox(height: AppSizes.giant),
              QualityRowsCard(quality: q),
              const SizedBox(height: AppSizes.giant),
              PillButton(
                label: LocaleKeys.quality_retake.tr(),
                icon: Icons.refresh,
                onTap: () => _retake(context),
              ),
              const SizedBox(height: AppSizes.l),
              PillButton(
                label: LocaleKeys.quality_continue.tr(),
                background: AppColors.transparent,
                foreground: AppColors.violet,
                height: AppSizes.buttonCompact,
                fontSize: AppFontSizes.bodyLarge,
                onTap: () => _continue(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
