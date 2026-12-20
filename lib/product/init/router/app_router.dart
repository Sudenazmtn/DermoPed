import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/cubit/auth_cubit.dart';
import '../../../features/auth/cubit/auth_state.dart';
import '../../utils/enums/auth_mode.dart';
import '../di/di_manager.dart';
import 'app_routes.dart';

/// Oturum yokken her yol giriş ekranına çıkar; giriş yapan ya da misafir
/// olarak devam eden ana sayfaya geçer.
final GoRouter appRouter = GoRouter(
  routes: $appRoutes,
  refreshListenable: _AuthListenable(DIManager.authCubit),
  redirect: (context, state) {
    final signedOut = DIManager.authCubit.state.mode.isSignedOut;
    final login = const LoginRoute().location;
    final atLogin = state.matchedLocation == login;
    if (signedOut) return atLogin ? null : login;
    return atLogin ? const HomeRoute().location : null;
  },
);

/// Oturum türü değişince yönlendiriciyi yeniden çalıştırır.
final class _AuthListenable extends ChangeNotifier {
  _AuthListenable(AuthCubit cubit) : _mode = cubit.state.mode {
    _subscription = cubit.stream.listen(_onState);
  }

  AuthMode _mode;
  late final StreamSubscription<AuthState> _subscription;

  void _onState(AuthState state) {
    if (state.mode == _mode) return;
    _mode = state.mode;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
