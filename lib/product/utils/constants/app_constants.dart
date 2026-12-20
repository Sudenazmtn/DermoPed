import 'package:flutter/foundation.dart';

/// Paylaşılan iş kuralları. UI ölçüleri burada değil, token sınıflarındadır
/// (AppSizes, AppPaddings, AppRadius, AppIconSizes, AppFontSizes, AppRatios).
class AppConstants {
  AppConstants._();

  static const String appTitle = 'Dermi';
  static const String locale = 'tr';
  static const String localesPath = 'assets/locales';

  static const int conditionCount = 9;
  static const int topPredictions = 3;
  static const int weekDays = 7;
  static const int percentScale = 100;

  /// Cihazda tutulan en fazla tarama; aşılınca kaydedilmemiş en eski silinir.
  static const int historyLimit = 50;

  /// Geçmişin saklandığı klasör (uygulama belge klasörünün altında).
  static const String historyFolder = 'history';

  /// Tek analizde gönderilebilecek fotoğraf (sunucu sınırı: 5). Testte 3
  /// fotoğrafın ortalaması tek fotoğraftan daha doğru sonuç verdi.
  static const int maxPhotos = 3;

  /// Cihazda hiç kamera yoksa [CameraService] hatasının kodu.
  static const String noCameraCode = 'noCamera';

  /// Kamera paketinin izin hatalarının kodları bununla başlar.
  static const String cameraAccessPrefix = 'CameraAccess';

  /// Firestore koleksiyonları: `users/{uid}/scans/{id}`.
  static const String usersCollection = 'users';
  static const String scansCollection = 'scans';

  /// Firebase'in ağ hatası kodu; süre dolunca da bu kullanılır.
  static const String networkErrorCode = 'network-request-failed';

  /// Hesaba yazılan görüntülerin sınırı. [maxPhotos] fotoğraf ve ısı
  /// haritası birlikte Firestore'un 1 MiB belge sınırının altında kalır.
  static const int cloudImageMaxBytes = 250000;
  static const int cloudHeatmapMaxBytes = 200000;

  /// Açık rıza metninin sürümü; onayla birlikte kaydedilir.
  static const int consentVersion = 1;

  static const int minPasswordLength = 8;

  static const int imageMaxWidth = 1024;
  static const int imageQuality = 90;
  static const String uploadFieldName = 'file';
  static const String uploadFileName = 'scan.jpg';
  static const String predictPath = '/predict';
  static const int httpOk = 200;

  /// Varsayılan true: sunucuya gitmeden örnek sonuç döner (herkesin makinesinde çalışır).
  /// Gerçek modeli denemek için: --dart-define=USE_MOCK=false
  static const bool useMock = bool.fromEnvironment(
    'USE_MOCK',
    defaultValue: true,
  );

  /// Varsayılan: Android emülatöründe bilgisayarın localhost'u 10.0.2.2'dir;
  /// Chrome'da (web) doğrudan 127.0.0.1 kullanılır.
  /// Gerçek telefonda bilgisayarın yerel IP'siyle çalıştır:
  /// --dart-define=API_BASE_URL=http://192.168.1.20:8000
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: kIsWeb ? 'http://127.0.0.1:8000' : 'http://10.0.2.2:8000',
  );

  static const List<String> statPlaceholders = ['—', '—', '—'];
}
