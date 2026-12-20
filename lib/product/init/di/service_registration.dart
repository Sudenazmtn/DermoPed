import 'package:get_it/get_it.dart';

import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../services/camera_service.dart';
import '../../services/image_picker_service.dart';

void registerServices(GetIt getIt) {
  getIt
    ..registerLazySingleton<ApiService>(ApiService.new)
    ..registerLazySingleton<CameraService>(CameraService.new)
    ..registerLazySingleton<ImagePickerService>(ImagePickerService.new)
    ..registerLazySingleton<AuthService>(AuthService.new);
}
