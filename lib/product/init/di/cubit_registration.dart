import 'package:get_it/get_it.dart';

import '../../../features/history/cubit/history_cubit.dart';
import '../../services/history_storage_service.dart';

/// Yalnızca uygulama boyunca yaşayan global cubit'ler.
void registerCubits(GetIt getIt) {
  getIt.registerLazySingleton<HistoryCubit>(
    () => HistoryCubit(storage: getIt<HistoryStorageService>()),
  );
}
