import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/utils/enums/view_status.dart';

part 'login_state.freezed.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(ViewStatus.initial) ViewStatus status,

    /// true: kayıt formu, false: giriş formu.
    @Default(false) bool isRegister,
    @Default(false) bool showPassword,

    /// Taramaların hesapta saklanmasına onay; baştan kapalıdır.
    @Default(false) bool storeScans,

    /// Gösterilecek kısa mesaj (hata ya da bilgi).
    String? message,
  }) = _LoginState;
}
