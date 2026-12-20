import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/models/app_user.dart';
import '../../../product/services/auth_service.dart';
import '../../../product/services/cloud_history_store.dart';
import '../../../product/services/history_storage_service.dart';
import '../../../product/services/history_store.dart';
import '../../../product/utils/enums/auth_mode.dart';
import '../../../product/utils/error/cloud_call.dart';
import '../../history/cubit/history_cubit.dart';
import 'auth_state.dart';

/// Oturum; uygulama boyunca yaşar (DI'da global). Kullanıcıya göre geçmişin
/// nerede duracağını da seçer: onay varsa hesap, yoksa yalnızca cihaz.
/// Hatalar çağıran ekranın cubit'ine fırlar.
final class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this._auth, required this._history})
    : super(const AuthState());

  final AuthService _auth;
  final HistoryCubit _history;

  /// Açılışta önceki oturumu geri yükler; olmazsa giriş ekranı gösterilir.
  Future<void> restore() async {
    try {
      final user = await _auth.restore().orNetworkError();
      if (user != null) await _enter(user);
    } on Object catch (e, st) {
      debugPrint('AuthCubit.restore: $e\n$st');
    }
  }

  Future<void> signIn(String email, String password) async =>
      _enter(await _auth.signIn(email, password));

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required bool storeScans,
  }) async => _enter(
    await _auth.register(
      name: name,
      email: email,
      password: password,
      storeScans: storeScans,
    ),
  );

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordReset(email);

  /// Hesapsız kullanım; hiçbir şey Firebase'e gitmez.
  Future<void> continueAsGuest() async {
    await _history.open(_deviceStore());
    emit(const AuthState(mode: AuthMode.guest));
  }

  /// Oturumu (ya da misafir kullanımını) bitirir, giriş ekranına döner.
  /// Geçmişin yazılması bitmeden çıkılmaz.
  Future<void> signOut() async {
    await _history.open(null);
    if (state.mode.isUser) await _auth.signOut();
    emit(const AuthState());
  }

  Future<void> deleteAccount(String password) async {
    final user = state.user;
    if (user == null) return;
    await _auth.deleteAccount(password);
    // Onay vermemiş kullanıcının cihazdaki taramaları da silinir.
    if (!user.storeScans) _history.clear();
    await _history.open(null);
    emit(const AuthState());
  }

  /// Onayı değiştirir ve geçmişi taşır. Onay geri alınırsa hesaptaki
  /// taramalar silinir, cihazda kalır.
  Future<void> setStoreScans({required bool value}) async {
    final user = state.user;
    if (user == null || user.storeScans == value) return;
    final next = user.copyWith(storeScans: value);
    if (value) {
      await _auth.setStoreScans(user.uid, value: true);
      await _history.moveTo(_storeOf(next));
    } else {
      await _history.moveTo(_storeOf(next));
      await _auth.setStoreScans(user.uid, value: false);
    }
    emit(state.copyWith(user: next));
  }

  Future<void> _enter(AppUser user) async {
    await _history.open(_storeOf(user));
    emit(AuthState(mode: AuthMode.user, user: user));
  }

  HistoryStore? _storeOf(AppUser user) => user.storeScans
      ? CloudHistoryStore(uid: user.uid)
      : _deviceStore(owner: user.uid);

  /// Tarayıcıda cihaz klasörü yoktur; geçmiş yalnızca bellekte kalır.
  HistoryStore? _deviceStore({String? owner}) =>
      kIsWeb ? null : HistoryStorageService(owner: owner);
}
