import 'dart:async';

import 'package:camera/camera.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../../init/localization/locale_keys.g.dart';
import '../constants/app_constants.dart';
import 'api_exception.dart';

/// Hatayı kullanıcıya gösterilecek lokalize mesaja çevirir.
/// Ham exception metni kullanıcıya hiçbir zaman gösterilmez.
class ErrorMessageMapper {
  ErrorMessageMapper._();

  static String fromException(Object error) => keyFor(error).tr();

  static String keyFor(Object error) {
    if (error is TimeoutException) return LocaleKeys.errors_timeout;
    if (error is http.ClientException) return LocaleKeys.errors_network;
    if (error is ApiException) return LocaleKeys.errors_server;
    if (error is FormatException || error is TypeError) {
      return LocaleKeys.errors_badResponse;
    }
    if (error is FirebaseException) return _firebaseKey(error.code);
    if (error is CameraException) {
      return error.code.startsWith(AppConstants.cameraAccessPrefix)
          ? LocaleKeys.errors_permission
          : LocaleKeys.errors_noCamera;
    }
    if (error is PlatformException) return LocaleKeys.errors_permission;
    if (error is UnimplementedError || error is StateError) {
      return LocaleKeys.errors_noCamera;
    }
    return LocaleKeys.errors_unknown;
  }

  static String _firebaseKey(String code) => switch (code) {
    AppConstants.networkErrorCode ||
    'unavailable' ||
    'no-app' => LocaleKeys.errors_network,
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' => LocaleKeys.errors_credentials,
    'email-already-in-use' => LocaleKeys.errors_emailInUse,
    'invalid-email' => LocaleKeys.errors_email,
    'weak-password' => LocaleKeys.errors_weakPassword,
    'too-many-requests' => LocaleKeys.errors_tooMany,
    'permission-denied' => LocaleKeys.errors_cloud,
    _ => LocaleKeys.errors_unknown,
  };
}
