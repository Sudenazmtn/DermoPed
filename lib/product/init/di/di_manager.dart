import 'package:get_it/get_it.dart';

import '../../../features/history/cubit/history_cubit.dart';
import '../../services/api_service.dart';
import '../../services/history_storage_service.dart';
import '../../services/image_picker_service.dart';
import 'cubit_registration.dart';
import 'service_registration.dart';

/// Bağımlılıklara tek erişim noktası.
class DIManager {
  DIManager._();

  static final GetIt _getIt = GetIt.instance;

  static void init() {
    registerServices(_getIt);
    registerCubits(_getIt);
  }

  static ApiService get apiService => _getIt<ApiService>();
  static ImagePickerService get imagePickerService =>
      _getIt<ImagePickerService>();
  static HistoryStorageService get historyStorageService =>
      _getIt<HistoryStorageService>();
  static HistoryCubit get historyCubit => _getIt<HistoryCubit>();

  static Future<void> reset() => _getIt.reset();
}
