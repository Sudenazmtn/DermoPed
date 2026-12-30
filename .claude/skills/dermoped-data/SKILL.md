---
name: dermoped-data
description: DermoPed (dermi) veri, state ve hata kuralları ve tarifleri: DIManager ile DI ve servis/cubit kaydı, model sunucusu sözleşmesi (FastAPI POST /predict, top3 / quality / heatmap_png_base64), ApiService mock / gerçek mod (AppConstants.useMock, baseUrl), ImagePickerService, freezed modeller (ClassScore, QualityReport, ScanResult, HistoryEntry), 9 sınıf anahtarı ve conditions.dart (LocaleKeys), modelStats, Cubit + freezed state kalıbı (ViewStatus, isClosed, pending), HistoryCubit, hata yönetimi (ApiException, ErrorMessageMapper, AppSnackBar), izinler. Servis, model, cubit, state, DI kaydı, sunucu sözleşmesi, sınıf listesi, geçmiş ya da hata akışı yazarken veya değiştirirken kullan (API, sunucu, model, tahmin, sınıf, cubit, state, geçmiş, hata; api, server, predict, cubit, history, error handling).
---

# DermoPed — Veri, DI, State ve Hata Yönetimi

Bu skill `dermoped-flutter` çekirdek kurallarının parçasıdır; çekirdek kurallar her zaman geçerlidir.

**Kapsam:** § 11 (DI, servisler, sözleşme, modeller, sınıflar, cubit/state, geçmiş, hata, izinler).

---

## 11. Veri Katmanı

### 11.1 Katmanlar ve DI

| Katman | Dosya | Görev |
|---|---|---|
| DI | `lib/product/init/di/di_manager.dart` | Tek erişim noktası: `DIManager.apiService`, `.cameraService`, `.imagePickerService`, `.authCubit`, `.historyCubit` |
| Sunucu | `lib/product/services/api_service.dart` | Görüntüyü gönderir, cevabı `ScanResult`'a çevirir. `http` yalnızca burada |
| Kamera / galeri | `lib/product/services/image_picker_service.dart` | `image_picker` yalnızca burada; iptalde `null` |
| Hesap | `lib/product/services/auth_service.dart` | Firebase Authentication + `users/{uid}`; `AuthCubit` kullanır |
| Geçmiş arayüzü | `lib/product/services/history_store.dart` | `load` / `save` / `clear` / `place`; iki uygulaması var |
| Geçmiş (hesap) | `lib/product/services/cloud_history_store.dart` | Firestore `users/{uid}/scans`; yalnızca rıza verende |
| Geçmiş (cihaz) | `lib/product/services/history_storage_service.dart` | Uygulama belge klasöründe `history/`: `<id>_image.jpg`, `<id>_heat.png` + `history.json`. `path_provider` yalnızca burada |
| Modeller | `lib/product/models/` | freezed: `ClassScore`, `QualityReport` (json), `ScanResult`, `HistoryEntry`; `ConditionInfo` (anahtar tutar) |
| Statik içerik | `lib/product/data/conditions.dart` | `allConditions`, `conditionOf(key)`, `modelStats` |
| Hata | `lib/product/utils/error/` | `ApiException`, `ErrorMessageMapper` |

**Yeni servis:** `product/services/<ad>_service.dart` → `service_registration.dart`'ta `registerLazySingleton` → `DIManager`'a getter. Kullanım her yerde `DIManager.xService`; `XService()` kurucusu feature kodunda yazılmaz.

**Yeni global cubit:** yalnızca uygulama boyunca yaşayan ve birden çok ekranın okuduğu state için (bugün `AuthCubit` ve `HistoryCubit`): `cubit_registration.dart` + `DIManager` getter + `app.dart`'ta `BlocProvider.value`. Ekran kapsamlı cubit'ler DI'a kaydedilmez.

### 11.2 Model Sunucusu Sözleşmesi

```
POST {AppConstants.baseUrl}/predict      multipart/form-data, alan adı "file" (scan.jpg), 1-5 kez

200 OK
{
  "top3": [{"class": "chickenpox", "prob": 0.72}, ...],   zorunlu, en az 1 eleman
  "uncertain": false,        opsiyonel, en yüksek olasılık 0,40'ın altındaysa true
  "photo_count": 3,          opsiyonel
  "quality": {"brightness_ok": true, "sharpness_ok": false, "contrast_ok": true},   opsiyonel
  "heatmap_png_base64": "..."                              opsiyonel, ilk fotoğrafın dikkat x gradyan haritası
}
```

- İstemci `top3`'ü olasılığa göre sıralar; `ScanResult.best` ilk eleman. `prob` 0–1; `class` § 11.3 anahtarlarından.
- `quality` ya da bir alanı eksikse `true` varsayılır (`QualityReport` `@Default(true)`).
- Zaman aşımı `AppDurations.apiTimeout`; 200 dışı → `ApiException(statusCode)`; bozuk JSON → `FormatException` / `TypeError`.
- **Sözleşme değişirse** aynı değişiklikte `api_service.dart` doc yorumu, `README.md` "Modeli bağlamak" ve bu bölüm güncellenir.

#### Mock / gerçek mod (`AppConstants`)

```dart
static const bool useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);
static const String baseUrl = String.fromEnvironment('API_BASE_URL', ...);   // varsayılan yerel sunucu
```

- Android emülatöründe `10.0.2.2`; gerçek telefonda bilgisayarın yerel IP'si.
- Mock: `AppDurations.mockDelay` bekler, sabit top3 döner, `sharpnessOk = imageBytes.length.isEven`, `isSample: true` (Result'ta "örnek veri" etiketi + örnek ısı haritası). Mock davranışı demo için bilinçlidir; iki akış (Result, Quality) erişilebilir kalmalı.

### 11.3 Sınıflar — 9 Anahtar

`conditions.dart` anahtar + `LocaleKeys` tutar; metin `tr.json`'da (`condition_<ad>Name/Subtitle/LookN`, etiketler `tag_*`):

| Anahtar (veri seti klasörü) | LocaleKeys öneki |
|---|---|
| `chickenpox` | `condition_chickenpox` |
| `scabies` | `condition_scabies` |
| `pediculosis` | `condition_pediculosis` |
| `urticaria` | `condition_urticaria` |
| `viral_exanthema` | `condition_viralExanthema` |
| `iatrogenic_drug_induced_exanthema` | `condition_drugExanthema` |
| `maculopapular_exanthema` | `condition_maculopapularExanthema` |
| `morbilliform_exanthema` | `condition_morbilliformExanthema` |
| `polymorphous_exanthema` | `condition_polymorphousExanthema` |

- Anahtarlar veri seti klasör adları ve modelin sınıf adlarıyla **birebir aynı**; yeniden adlandırılmaz.
- Bilinmeyen anahtar: `conditionOf` `nameKey: ''` döner, `ConditionInfo.name` ham anahtarı gösterir; çökme yok.
- Sınıf eklenir/çıkarılırsa: `allConditions`, `tr.json`, `AppConstants.conditionCount`, test ve README birlikte güncellenir.
- `modelStats` (`[hasta, görüntü, test F1]`) yalnızca EDA / deney sonuçlarından girilir; kaynağı belli değilse boş kalır (`AppConstants.statPlaceholders` gösterilir).

### 11.4 Cubit + State Kalıbı

```dart
@freezed
abstract class XState with _$XState {
  const factory XState({
    @Default(ViewStatus.initial) ViewStatus status,
    XModel? data,
    String? errorMessage,
  }) = _XState;
}

final class XCubit extends Cubit<XState> {
  XCubit() : super(const XState());

  Future<void> load() async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    try {
      final data = await DIManager.xService.fetch();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success, data: data));
    } on Object catch (e, st) {
      debugPrint('XCubit.load: $e\n$st');
      if (isClosed) return;
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: ErrorMessageMapper.fromException(e),
      ));
    }
  }
}
```

- State `@freezed abstract class`; `copyWith`'te `null` geçmek alanı temizler (`errorMessage: null`). Elle `copyWith` / `Equatable` yok. Listeler yerinde değiştirilmez; yeni liste atanır.
- Her async metot `on Object catch (e, st)`; sıra: `debugPrint` → `ErrorMessageMapper` ile mesaj emit. Async sonrası `emit` öncesi `if (isClosed) return;`.
- Türetilmiş veri (filtrelenmiş liste, boş durum anahtarı, `isSaved`) state'te `const XState._()` ile getter/metot olarak (`HistoryState.filtered`, `emptyKey`).
- **Navigasyon verisi:** cubit yönlendirmez; state'e "tüketilecek" veri koyar (`CaptureState.pending`), view `BlocListener` ile gider ve `consumePending()` çağırır.
- Çift tetiklemeye karşı `if (state.status.isLoading) return;`.

### 11.5 Geçmiş (`HistoryCubit`)

- `add(result, completed:)` en yeniyi başa ekler; `complete(result)`, `toggleSaved(result)` kaydı **nesne kimliğiyle** (`identical`) bulur; `setFilter(filter)`.
- `HistoryState.filtered({now})` hafta filtresinde `AppConstants.weekDays`; `entryOf`, `isSaved`, `emptyKey`.
- `remove(result)` tek kaydı, `clear()` hepsini siler (dosyalarıyla birlikte).
- **Kalıcı** (`dermoped-flutter` § 7.6): depoyu `AuthCubit` seçer (`open`): rıza varsa hesap, yoksa cihaz, tarayıcıda rıza yoksa yalnızca bellek. Her değişiklik sırayla `save` edilir.
- `moveTo(target)` rıza değişince geçmişi taşır: eski depoyu yeniden okur, hedefe yazar, sonra eskisini `clear` ile boşaltır. Mock (`isSample`) sonuçlar da saklanır.
- `HistoryEntry.id` (`HistoryEntry.idOf`: tarama zamanı, mikrosaniye) kaydı dosyalarına bağlar.
- Sınır `AppConstants.historyLimit` (50): aşılınca kaydedilmemiş en eski tarama, hepsi kaydedilmişse en eskisi atılır; yeni eklenen hiç atılmaz.
- Disk hatası cubit'te yalnızca `debugPrint`; kullanıcıya mesaj gösterilmez, bellekteki geçmiş çalışmaya devam eder.

### 11.6 Hata Yönetimi

| Katman | Kural |
|---|---|
| Servis | Hata **yutmaz**: ağ hatası, zaman aşımı, 200 dışı durum, bozuk JSON yukarı fırlar. `null` yalnızca "kullanıcı iptal etti" (`ImagePickerService.pick`). İstisna: `HistoryStorageService.load` bozuk `history.json`'da boş liste döner, bozuk ya da fotoğrafı eksik kaydı atlar |
| Cubit | `on Object catch (e, st)` → `debugPrint` → `errorMessage = ErrorMessageMapper.fromException(e)` |
| View | `BlocListener` (`listenWhen` errorMessage değişimi) → `AppSnackBar.error(context, state.errorMessage!)` |
| Mesaj | `ErrorMessageMapper.keyFor`: `TimeoutException` → `errors_timeout`, `http.ClientException` → `errors_network`, `ApiException` → `errors_server`, `FormatException` / `TypeError` → `errors_badResponse`, `PlatformException` → `errors_permission`, `UnimplementedError` / `StateError` → `errors_noCamera`, diğer → `errors_unknown`. Ham exception (`'$e'`) kullanıcıya **hiç** gösterilmez |
| Geliştirici | `debugPrint`; hata raporlama servisi (Crashlytics vb.) yok ve proje sahibine sorulmadan eklenmez |

Yeni hata tipi: `ErrorMessageMapper.keyFor`'a case + `tr.json`'a `errors_*` anahtarı + test.

### 11.7 İzinler ve Platform Ayarları

| Platform | Ayar | Durum |
|---|---|---|
| iOS `ios/Runner/Info.plist` | `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` (Türkçe) | Var |
| Android `android/app/src/main/AndroidManifest.xml` | `INTERNET` izni, `android:usesCleartextTraffic="true"` | Var; sunucu https'e geçince cleartext kaldırılmalı |

---

## Tarifler

### T1. Sunucu cevabına yeni alan

1. İlgili freezed modele alan (`@JsonKey(name: 'snake_case')`, opsiyonelse nullable / `@Default`).
2. `ApiService.parse`'ta ayrıştır; mock'ta da doldur ya da `null` bırak. `build_runner`.
3. Sözleşmeyi § 11.2, `api_service.dart` doc yorumu ve README'de güncelle.
4. `ApiService.parse` testi (`test/widget_test.dart`).

### T2. Gerçek sunucuya geçiş

1. `--dart-define=USE_MOCK=false`, telefonda ayrıca `--dart-define=API_BASE_URL=http://BILGISAYAR_IP:8000` (commit'e gizli bilgi ya da kişisel IP konmaz).
2. İzinler hazır (§ 11.7); https ise Android cleartext ayarını kaldır.
3. Akışları dene: başarılı tahmin, düşük kalite, sunucu kapalı (`errors_network`), yavaş ağ (`errors_timeout`), bozuk cevap.
4. Sınıf anahtarlarının § 11.3 ile eşleştiğini kontrol et.

### T3. Yeni ekran cubit'i

Referans: `lib/features/capture/cubit/`.

1. `cubit/<ad>_state.dart`: `@freezed` + `part '<ad>_state.freezed.dart'`; gerekiyorsa `ViewStatus status`, `String? errorMessage`.
2. `cubit/<ad>_cubit.dart`: § 11.4 kalıbı; servisler `DIManager` üzerinden.
3. View: `BlocProvider(create: (_) => XCubit()..load())`; hata için `BlocListener` + `AppSnackBar`.
4. `build_runner`; saf mantık için test.

### T4. Kalite ölçütü eklemek / değiştirmek

1. `QualityReport`'a alan (`@JsonKey`, `@Default(true)`) + `allOk` ve `_pick` önceliği (netlik → parlaklık → kontrast → yeni).
2. `tr.json`'a `quality_badgeX`, `headlineX`, `detailX`, `issueX`, satır başlığı/alt yazısı; LocaleKeys üret.
3. `QualityRowsCard` ve `CaptureQualityChips`'e satır/çip.
4. `badgeKey` / `issueKey` testi.
