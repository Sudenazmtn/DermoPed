import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';
import '../models/app_user.dart';
import '../utils/constants/app_constants.dart';
import '../utils/error/cloud_call.dart';

/// Hesap işlemleri (Firebase Authentication) ve kullanıcı bilgisi
/// (Firestore `users/{uid}`). Hata yutmaz; cubit yakalar.
class AuthService {
  static const String _kName = 'name';
  static const String _kEmail = 'email';
  static const String _kCreatedAt = 'createdAt';
  static const String _kStoreScans = 'storeScans';
  static const String _kConsentAt = 'consentAt';
  static const String _kConsentVersion = 'consentVersion';

  FirebaseAuth get _auth => FirebaseAuth.instance;

  DocumentReference<Map<String, dynamic>> _doc(String uid) => FirebaseFirestore
      .instance
      .collection(AppConstants.usersCollection)
      .doc(uid);

  /// Firebase'i ilk ihtiyaçta başlatır. İnternet yoksa hata verir, sonraki
  /// denemede yeniden dener; uygulama misafir olarak çalışmaya devam eder.
  Future<void> _ready() async {
    if (Firebase.apps.isNotEmpty) return;
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    ).orNetworkError();
    await _auth.setLanguageCode(AppConstants.locale);
  }

  /// Önceki oturum açıksa kullanıcıyı, değilse null döner.
  Future<AppUser?> restore() async {
    await _ready();
    final user = await _auth.authStateChanges().first;
    return user == null ? null : _profile(user);
  }

  Future<AppUser> signIn(String email, String password) async {
    await _ready();
    final credential = await _auth
        .signInWithEmailAndPassword(email: email, password: password)
        .orNetworkError();
    try {
      return await _profile(credential.user!);
    } on Object {
      await _auth.signOut();
      rethrow;
    }
  }

  /// Hesabı açar ve bilgisini yazar. Bilgi yazılamazsa hesap geri silinir ki
  /// kullanıcı aynı e-postayla yeniden deneyebilsin.
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
    required bool storeScans,
  }) async {
    await _ready();
    final credential = await _auth
        .createUserWithEmailAndPassword(email: email, password: password)
        .orNetworkError();
    final user = credential.user!;
    try {
      await _doc(user.uid).set({
        _kName: name,
        _kEmail: email,
        _kCreatedAt: FieldValue.serverTimestamp(),
        ..._consent(storeScans),
      }).orNetworkError();
    } on Object {
      await _undoRegister(user);
      rethrow;
    }
    return AppUser(
      uid: user.uid,
      name: name,
      email: email,
      storeScans: storeScans,
    );
  }

  Future<void> sendPasswordReset(String email) async {
    await _ready();
    await _auth.sendPasswordResetEmail(email: email).orNetworkError();
  }

  Future<void> setStoreScans(String uid, {required bool value}) =>
      _doc(uid).update(_consent(value)).orNetworkError();

  Future<void> signOut() => _auth.signOut();

  /// Önce şifreyi doğrular, sonra taramaları, bilgileri ve hesabı siler.
  Future<void> deleteAccount(String password) async {
    final user = _auth.currentUser!;
    await user
        .reauthenticateWithCredential(
          EmailAuthProvider.credential(email: user.email!, password: password),
        )
        .orNetworkError();
    final doc = _doc(user.uid);
    final scans = await doc
        .collection(AppConstants.scansCollection)
        .get()
        .orNetworkError();
    await Future.wait([for (final scan in scans.docs) scan.reference.delete()])
        .orNetworkError();
    await doc.delete().orNetworkError();
    await user.delete().orNetworkError();
  }

  Map<String, Object> _consent(bool value) => {
    _kStoreScans: value,
    _kConsentAt: FieldValue.serverTimestamp(),
    _kConsentVersion: AppConstants.consentVersion,
  };

  Future<AppUser> _profile(User user) async {
    final snapshot = await _doc(user.uid).get().orNetworkError();
    final data = snapshot.data();
    return AppUser(
      uid: user.uid,
      name: data?[_kName] as String? ?? '',
      email: user.email ?? '',
      storeScans: data?[_kStoreScans] == true,
    );
  }

  Future<void> _undoRegister(User user) async {
    try {
      await user.delete().orNetworkError();
    } on Object catch (e) {
      debugPrint('AuthService.register: hesap geri alınamadı: $e');
      await _auth.signOut();
    }
  }
}
