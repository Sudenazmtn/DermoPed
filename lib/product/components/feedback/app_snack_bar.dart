import 'package:flutter/material.dart';

/// Kısa geri bildirim; feature kodu `ScaffoldMessenger`'ı doğrudan çağırmaz.
class AppSnackBar {
  AppSnackBar._();

  static void error(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
