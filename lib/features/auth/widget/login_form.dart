import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/legal_links.dart';
import '../../../product/components/button/pill_button.dart';
import '../../../product/components/input/app_text_field.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import 'consent_checkbox.dart';
import 'login_links.dart';

/// Ad (kayıtta) · e-posta · şifre ve düğmeler.
final class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

final class _LoginFormState extends State<LoginForm> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() => context.read<LoginCubit>().submit(
    name: _name.text,
    email: _email.text,
    password: _password.text,
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final busy = state.status.isLoading;
        final isRegister = state.isRegister;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isRegister) ...[
              AppTextField(
                controller: _name,
                labelKey: LocaleKeys.auth_name,
                icon: Icons.person_outline,
              ),
              const SizedBox(height: AppSizes.xl),
            ],
            AppTextField(
              controller: _email,
              labelKey: LocaleKeys.auth_email,
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppSizes.xl),
            AppTextField(
              controller: _password,
              labelKey: LocaleKeys.auth_password,
              icon: Icons.lock_outline,
              obscure: !state.showPassword,
              onToggleObscure: cubit.togglePassword,
              onSubmitted: _submit,
            ),
            if (isRegister) ...[
              const SizedBox(height: AppSizes.xl),
              ConsentCheckbox(
                value: state.storeScans,
                onChanged: busy ? null : cubit.setStoreScans,
              ),
              const LegalLinks(),
            ],
            const SizedBox(height: AppSizes.giant),
            PillButton(
              label:
                  (busy
                          ? LocaleKeys.auth_wait
                          : isRegister
                          ? LocaleKeys.auth_register
                          : LocaleKeys.auth_signIn)
                      .tr(),
              onTap: busy ? null : _submit,
            ),
            const SizedBox(height: AppSizes.l),
            LoginLinks(
              isRegister: isRegister,
              busy: busy,
              onForgot: () => cubit.sendPasswordReset(_email.text),
            ),
          ],
        );
      },
    );
  }
}
