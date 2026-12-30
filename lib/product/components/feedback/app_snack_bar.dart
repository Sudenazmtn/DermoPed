import 'package:material_ui/material_ui.dart';

/// Kısa geri bildirim; feature kodu `ScaffoldMessenger`'ı doğrudan çağırmaz.
class AppSnackBar {
  AppSnackBar._();

  static void error(BuildContext context, String message) =>
      show(context, message);

  static void show(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
