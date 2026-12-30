import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'product/init/di/di_manager.dart';
import 'product/init/localization/localization_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  DIManager.init();
  await DIManager.authCubit.restore();
  runApp(
    EasyLocalization(
      supportedLocales: LocalizationManager.supportedLocales,
      path: LocalizationManager.path,
      fallbackLocale: LocalizationManager.tr,
      startLocale: LocalizationManager.tr,
      child: const App(),
    ),
  );
}
