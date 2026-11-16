import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../../init/localization/locale_keys.g.dart';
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
    if (error is PlatformException) return LocaleKeys.errors_permission;
    if (error is UnimplementedError || error is StateError) {
      return LocaleKeys.errors_noCamera;
    }
    return LocaleKeys.errors_unknown;
  }
}
