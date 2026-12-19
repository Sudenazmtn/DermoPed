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

  /// Varsayılan: Android emülatöründe bilgisayarın localhost'u 10.0.2.2'dir.
  /// Gerçek telefonda bilgisayarın yerel IP'siyle çalıştır:
  /// --dart-define=API_BASE_URL=http://192.168.1.20:8000
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  static const List<String> statPlaceholders = ['—', '—', '—'];
}
