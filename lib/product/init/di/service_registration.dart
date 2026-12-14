import 'package:get_it/get_it.dart';

import '../../services/api_service.dart';
import '../../services/history_storage_service.dart';
import '../../services/image_picker_service.dart';

void registerServices(GetIt getIt) {
  getIt
    ..registerLazySingleton<ApiService>(ApiService.new)
    ..registerLazySingleton<ImagePickerService>(ImagePickerService.new)
    ..registerLazySingleton<HistoryStorageService>(HistoryStorageService.new);
}
