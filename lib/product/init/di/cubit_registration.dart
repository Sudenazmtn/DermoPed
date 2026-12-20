import 'package:get_it/get_it.dart';

import '../../../features/auth/cubit/auth_cubit.dart';
import '../../../features/history/cubit/history_cubit.dart';
import '../../services/auth_service.dart';

/// Yalnızca uygulama boyunca yaşayan global cubit'ler.
void registerCubits(GetIt getIt) {
  getIt
    ..registerLazySingleton<HistoryCubit>(HistoryCubit.new)
    ..registerLazySingleton<AuthCubit>(
      () =>
          AuthCubit(auth: getIt<AuthService>(), history: getIt<HistoryCubit>()),
    );
}
