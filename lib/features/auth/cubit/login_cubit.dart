import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/init/di/di_manager.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/utils/constants/app_constants.dart';
import '../../../product/utils/enums/view_status.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'login_state.dart';

/// Giriş / kayıt formu. Başarılı olunca `AuthCubit` değişir, yönlendirici
/// ana sayfaya geçer.
final class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void toggleForm() =>
      emit(state.copyWith(isRegister: !state.isRegister, message: null));

  void togglePassword() =>
      emit(state.copyWith(showPassword: !state.showPassword));

  void setStoreScans(bool value) => emit(state.copyWith(storeScans: value));

  Future<void> submit({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim();
    final isRegister = state.isRegister;
    final problem =
        emailProblem(cleanEmail) ??
        (isRegister
            ? registerProblem(
                cleanName,
                password,
                consent: state.storeScans,
              )
            : signInProblem(password));
    if (problem != null) return _show(problem);
    final auth = DIManager.authCubit;
    await _run(
      () => isRegister
          ? auth.register(
              name: cleanName,
              email: cleanEmail,
              password: password,
              storeScans: state.storeScans,
            )
          : auth.signIn(cleanEmail, password),
    );
  }

  Future<void> sendPasswordReset(String email) async {
    final cleanEmail = email.trim();
    final problem = emailProblem(cleanEmail);
    if (problem != null) return _show(problem);
    await _run(
      () => DIManager.authCubit.sendPasswordReset(cleanEmail),
      doneKey: LocaleKeys.auth_resetSent,
    );
  }

  Future<void> continueAsGuest() =>
      _run(() => DIManager.authCubit.continueAsGuest());

  /// E-postadaki sorunun metin anahtarı; sorun yoksa null.
  static String? emailProblem(String email) {
    final at = email.indexOf('@');
    final ok = at > 0 && email.indexOf('.', at) > at + 1;
    return ok && !email.endsWith('.') ? null : LocaleKeys.errors_email;
  }

  static String? signInProblem(String password) =>
      password.isEmpty ? LocaleKeys.errors_passwordEmpty : null;

  static String? registerProblem(
    String name,
    String password, {
    required bool consent,
  }) {
    if (name.isEmpty) return LocaleKeys.errors_nameEmpty;
    if (password.length < AppConstants.minPasswordLength) {
      return LocaleKeys.errors_weakPassword;
    }
    if (!consent) return LocaleKeys.errors_consent;
    return null;
  }

  /// Aynı mesaj üst üste de görünsün diye önce temizlenir.
  void _show(String key) {
    emit(state.copyWith(message: null));
    emit(state.copyWith(message: key.tr()));
  }

  Future<void> _run(Future<void> Function() action, {String? doneKey}) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: ViewStatus.loading, message: null));
    try {
      await action();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success, message: doneKey?.tr()));
    } on Object catch (e, st) {
      debugPrint('LoginCubit: $e\n$st');
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          message: ErrorMessageMapper.fromException(e),
        ),
      );
    }
  }
}
