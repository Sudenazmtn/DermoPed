import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/feedback/app_snack_bar.dart';
import '../../../product/components/feedback/disclaimer.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/init/theme/app_theme.dart';
import '../../../product/utils/constants/app_colors.dart';
import '../../../product/utils/constants/app_font_sizes.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_ratios.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import '../widget/login_brand.dart';
import '../widget/login_form.dart';

/// 0 · Giriş / kayıt
final class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: BlocListener<LoginCubit, LoginState>(
        listenWhen: (p, c) => p.message != c.message && c.message != null,
        listener: (context, state) => AppSnackBar.show(context, state.message!),
        child: Scaffold(
          body: SafeArea(
            child: ListView(
              padding: AppPaddings.screen + AppPaddings.bottomGiant,
              children: [
                const LoginBrand(),
                const SizedBox(height: AppSizes.giant),
                BlocSelector<LoginCubit, LoginState, bool>(
                  selector: (state) => state.isRegister,
                  builder: (context, isRegister) => Text(
                    (isRegister
                            ? LocaleKeys.auth_registerTitle
                            : LocaleKeys.auth_signInTitle)
                        .tr(),
                    style: AppTheme.display(
                      AppFontSizes.hero,
                      height: AppRatios.lineHeightHeading,
                      letterSpacing: AppRatios.letterSpacingHero,
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                Text(
                  LocaleKeys.auth_subtitle.tr(),
                  style: AppTheme.body(
                    AppFontSizes.bodyLarge,
                    color: AppColors.muted,
                    height: AppRatios.lineHeightParagraph,
                  ),
                ),
                const SizedBox(height: AppSizes.mega),
                const LoginForm(),
                const SizedBox(height: AppSizes.xl),
                const Disclaimer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
