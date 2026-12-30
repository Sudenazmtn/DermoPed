import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/app_bar/screen_header.dart';
import '../../../product/components/feedback/app_snack_bar.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_paddings.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../../auth/cubit/auth_cubit.dart';
import '../cubit/account_cubit.dart';
import '../cubit/account_state.dart';
import '../widget/account_actions.dart';
import '../widget/account_card.dart';

/// 7 · Hesabım
final class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthCubit>().state.user;
    return BlocProvider(
      create: (_) => AccountCubit(),
      child: BlocListener<AccountCubit, AccountState>(
        listenWhen: (p, c) =>
            p.errorMessage != c.errorMessage && c.errorMessage != null,
        listener: (context, state) =>
            AppSnackBar.show(context, state.errorMessage!),
        child: Scaffold(
          body: SafeArea(
            child: ListView(
              padding: AppPaddings.screen + AppPaddings.bottomMega,
              children: [
                const ScreenHeader(titleKey: LocaleKeys.account_title),
                const SizedBox(height: AppSizes.giant),
                AccountCard(user: user),
                const SizedBox(height: AppSizes.huge),
                AccountActions(user: user),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
