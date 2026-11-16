import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/components/app_bar/screen_header.dart';
import '../../../product/components/feedback/app_snack_bar.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/router/app_routes.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/capture_cubit.dart';
import '../cubit/capture_state.dart';
import '../widget/capture_controls.dart';
import '../widget/capture_preview.dart';
import '../widget/capture_tip.dart';

/// 2 · Fotoğraf çek
final class CaptureView extends StatelessWidget {
  const CaptureView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CaptureCubit(),
      child: const _CaptureBody(),
    );
  }
}

final class _CaptureBody extends StatelessWidget {
  const _CaptureBody();

  void _onState(BuildContext context, CaptureState state) {
    final message = state.errorMessage;
    if (state.status.isFailure && message != null) {
      AppSnackBar.error(context, message);
    }
    final pending = state.pending;
    if (pending == null) return;
    context.read<CaptureCubit>().consumePending();
    if (pending.quality.allOk) {
      ResultRoute($extra: pending).push<void>(context);
    } else {
      QualityRoute($extra: pending).push<void>(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CaptureCubit, CaptureState>(
      listenWhen: (p, c) =>
          p.pending != c.pending || p.errorMessage != c.errorMessage,
      listener: _onState,
      child: Scaffold(
        backgroundColor: AppColors.dark,
        body: SafeArea(
          child: Padding(
            padding: AppPaddings.screen + AppPaddings.bottomMega,
            child: const Column(
              children: [
                ScreenHeader(titleKey: LocaleKeys.capture_title, dark: true),
                SizedBox(height: AppSizes.xxxl),
                Expanded(child: CapturePreview()),
                SizedBox(height: AppSizes.xxxl),
                CaptureTip(),
                SizedBox(height: AppSizes.mega),
                CaptureControls(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
