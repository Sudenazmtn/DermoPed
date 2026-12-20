import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/models/app_user.dart';
import '../../../product/utils/enums/auth_mode.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthMode.signedOut) AuthMode mode,

    /// Yalnızca [AuthMode.user] iken dolu.
    AppUser? user,
  }) = _AuthState;
}
