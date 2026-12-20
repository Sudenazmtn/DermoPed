import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// Giriş yapan kullanıcı. Şifre burada ya da veritabanında tutulmaz.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    required String name,
    required String email,

    /// Kullanıcı taramalarının hesabında saklanmasına onay verdi mi.
    @Default(false) bool storeScans,
  }) = _AppUser;
}
