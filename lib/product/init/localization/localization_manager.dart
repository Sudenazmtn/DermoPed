import 'package:flutter/widgets.dart';

import '../../utils/constants/app_constants.dart';

/// Desteklenen diller ve çeviri dosyalarının yolu. Şimdilik yalnızca Türkçe.
class LocalizationManager {
  LocalizationManager._();

  static const Locale tr = Locale(AppConstants.locale);
  static const List<Locale> supportedLocales = [tr];
  static const String path = AppConstants.localesPath;
}
