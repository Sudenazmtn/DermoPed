---
name: dermoped-flutter
description: DermoPed (dermi) Flutter projesinin çekirdek kodlama kuralları, çalışma akışı ve 'bitti' tanımı (format + analyze + test + generated kod senkronu), skill haritası, features/product klasör yapısı ve ekran akışı, feature blueprint (cubit/view/widget), 300 satır sınırı, isimlendirme (View / Cubit / State / Service suffix'leri), magic number ve hardcoded metin yasağı, view'da logic yasağı, tıbbi metin ve güvenlik ilkeleri, kontrol listesi. DermoPed'de herhangi bir kod yazarken, değiştirirken, düzeltirken ya da refactor ederken kullan (ekran, feature, bug fix, yeni dosya, metin, çeviri; screen, feature, fix, refactor, translation). Ayrıntılar için ilgili konu skill'ini de yükle: dermoped-ui, dermoped-data.
---

# DermoPed — Flutter Çekirdek Kurallar

> DermoPed kodlama kurallarının tek kaynağı bu skill'lerdir; kural değişikliği yalnızca burada yapılır. `flutter_lints` zaten devrede; skill'ler onun üstüne mimari ve proje kuralları ekler.

## 0. Skill Haritası

Bölüm numaraları (§) skill'ler arasında ortaktır.

| Skill | Bölümler | Ne zaman |
|---|---|---|
| `dermoped-flutter` (bu) | § 0–5, 7, 8, 12–14 | Her zaman |
| `dermoped-ui` | § 6, 9, 10 | Ekran, widget, renk, yazı, boşluk, ortak bileşen |
| `dermoped-data` | § 11 | Servis, model, DI, sunucu sözleşmesi, sınıflar, geçmiş, hata |
| `dermoped-pr-check` | — | PR / branch review |

İnsanlara yönelik özet: [`README.md`](../../../README.md).

### 0.1 Çalışma Akışı ve "Bitti" Tanımı

1. **Yükle:** bu skill + işin dokunduğu alanın skill'i.
2. **Örneğe bak:** yazmadan önce aynı türden mevcut kodu oku. Cubit'li ekran için `lib/features/capture/`, cubit'siz ekran için `lib/features/quality/`, global cubit için `lib/features/history/cubit/`, ortak bileşen için `lib/product/components/button/pill_button.dart`, servis için `lib/product/services/api_service.dart`.
3. **Yaz:** yeni token / anahtar / bileşen icat etmeden önce mevcut olanı ara (`grep`): `AppSizes`, `AppPaddings`, `AppRadius`, `AppColors`, `LocaleKeys`, `product/components/`.
4. **Üret:** model / state / route değiştiyse `dart run build_runner build --delete-conflicting-outputs`; `tr.json` değiştiyse LocaleKeys üretimi (§ 14.3) + `dart format` ile formatla.
5. **Doğrula:**

   ```bash
   dart format lib test
   flutter analyze
   flutter test
   ```

   Üçü de temiz olmadan iş bitmiş sayılmaz. Generated dosyalar (`*.g.dart`, `*.freezed.dart`, `locale_keys.g.dart`) commit'lenir.
6. **Raporla:** ne değişti, hangi komutlar geçti, neyi doğrulamadın (ör. cihazda çalıştırılmadı, gerçek sunucuyla denenmedi) ve elle denenmesi gereken akışlar (§ 14).

Görev bir dosyayı, sınıfı, token'ı ya da anahtarı yeniden adlandırıyor veya siliyorsa `.claude/CLAUDE.md`, `README.md` ve skill'lerdeki atıfları da güncelle.

---

## 1. Proje Kimliği ve Stack

| Alan | Değer |
|------|-------|
| Proje | dermi — DermoPed veri setiyle eğitilen modelin çocuk cilt ön tarama arayüzü |
| Bağlam | Data Science dersi projesi, eğitim amaçlı; tıbbi tanı aracı değil |
| Platform | Flutter, iOS + Android |
| Backend | FastAPI model sunucusu `POST /predict` (`server/`; varsayılan mock, `USE_MOCK=false` ile gerçek model) |
| State | Cubit (`flutter_bloc`) + freezed state; `ViewStatus` enum'u |
| DI | `get_it` — `DIManager` facade |
| Routing | GoRouter + `go_router_builder` (typed route) |
| Localization | `easy_localization` — yalnızca `tr`; `LocaleKeys` |
| Serialization | freezed + `json_serializable` |
| Tema | Material 3 (`material_ui`; `package:flutter/material.dart` import edilmez), light; `AppColors`, `AppTheme.display / body` |
| Sabitler | `AppConstants` + token sınıfları (`utils/constants/`) |
| Linter | `flutter_lints` |
| Code generation | `build_runner` (freezed, json_serializable, go_router_builder) + `easy_localization:generate` |

**Yeni paket eklemek** bir mimari karardır: önce proje sahibine sorulur. (`path_provider` kalıcı geçmiş için bu şekilde eklendi.)

---

## 2. Klasör Yapısı

```
lib/
├── main.dart              # Bootstrap
├── app.dart               # MaterialApp.router, global provider'lar
├── features/<name>/       # Ekranlar (§ 3)
└── product/
    ├── components/        # 2+ feature'ın kullandığı UI (§ 9)
    ├── data/              # Statik içerik (conditions)
    ├── init/              # di/, localization/, router/, theme/
    ├── models/            # freezed modeller
    ├── services/          # Dış dünya: http, image_picker
    └── utils/             # constants/, enums/, error/, formatters/
```

- Yeni dosya bu klasörlerden birine girer; yeni üst klasör proje sahibine sorulmadan açılmaz.
- `http` yalnızca `product/services/api_service.dart`, `image_picker` yalnızca `product/services/image_picker_service.dart` içinde import edilir (widget'ta `ImageSource` enum'u serbest).
- Import'lar **göreli** yazılır (`'../../../product/...'`); testlerde `package:dermo_ped/...`.

### 2.1 Ekran Akışı

```
Home ──► Capture ──(quality.allOk)──► Result ──► Info
  │         └──(!allOk)──► Quality ──(yine de devam: pushReplacement)──► Result
  │                           └──(yeniden çek: pop)──► Capture
  └──► History ──(completed)──► Result
          ├──(!completed)──► Quality(fromHistory) ──(yeniden çek: pushReplacement)──► Capture
          └── HistoryNavBar: Ana sayfa (HomeRoute.go) · Tara (CaptureRoute.pushReplacement)
```

- `CaptureCubit.pick` analiz biten her taramayı `DIManager.historyCubit.add(result, completed: quality.allOk)` ile geçmişe yazar ve `state.pending`'e koyar; view `BlocListener` ile Result ya da Quality'ye gider ve `consumePending()` çağırır.
- "Yine de devam et" `HistoryCubit.complete`; Kaydet / yer imi `HistoryCubit.toggleSaved`.
- Result'taki "Yeni tarama" `const CaptureRoute().go(context)`: yığın Home + Capture olur.

---

## 3. Feature Blueprint

```
features/<name>/
├── cubit/                       # Yalnızca ekranın durumu varsa
│   ├── <name>_cubit.dart
│   └── <name>_state.dart        # freezed (+ ViewStatus gerekiyorsa)
├── view/<name>_view.dart        # Tek public XView: provider kabuğu + iskelet
└── widget/                      # Ekrana özel parçalar, dosya başına 1 public widget
```

- Cubit'siz ekran (Home, Quality, Info) yalnızca `view/` + `widget/` içerir.
- Ekran kapsamlı cubit `BlocProvider(create:)` ile view'da oluşturulur; **global** olanlar yalnızca `AuthCubit` ve `HistoryCubit` (`cubit_registration.dart` + `app.dart`'ta `BlocProvider.value`).
- Route tanımı `product/init/router/app_routes.dart`'a eklenir (`dermoped-ui` § 10).

---

## 4. Dosya Boyutu — 300 Satır Sınırı

`lib/` altındaki elle yazılmış her `.dart` dosyası en fazla **300 satır** (hedef ≤ 200); `build()` ≤ 80 (hedef 50). Generated dosyalar hariç. `part` ile bölmek yasak (freezed / json / route `part` satırları hariç).

Bölme sorumluluğa göre: ekran bölümleri `widget/` altına; 2+ feature'da kullanılan parça `product/components/`'a; büyüyen cubit ikiye.

**Mevcut durum:** En büyük dosya ~140 satır; sınırı aşan yok.

---

## 5. İsimlendirme ve Yorumlar

| Tip | Suffix | Örnek |
|-----|--------|-------|
| Ekran | `View` | `ResultView`, `HistoryView` |
| Cubit / State | `Cubit` / `State` | `CaptureCubit`, `CaptureState` |
| Servis | `Service` | `ApiService`, `ImagePickerService` |
| Route | `Route` | `ResultRoute` |
| Model | suffix yok | `ScanResult`, `HistoryEntry`, `ConditionInfo` |
| Widget | suffix yok | `PillButton`, `HistoryTile` |

- Identifier'lar **İngilizce**; kullanıcı metinleri yalnızca `assets/locales/tr.json`'da Türkçe.
- `Screen` / `Page` suffix'i kullanılmaz.
- Tüm sınıflar `final class` (freezed `abstract class` hariç); widget'lar `const` kurucu + `super.key`; method-widget (`Widget _buildX()`) yok.
- Dosya adı `snake_case`, dosya başına 1 public sınıf; `_Private` sınıf yalnızca kendi dosyasında.
- **Yorum:** public sınıf ve önemli sabitlerde kısa Türkçe `///` doc yorumu (`/// 4 · Sonuç + ısı haritası`). Kodu tekrar eden yorum yazılmaz; `TODO:` yalnızca README "Yapılacaklar"da karşılığı olan işler için.

---

## 7. Tıbbi Metin ve Güvenlik İlkeleri

Bu proje çocuk sağlığına dokunur. Aşağıdakiler **pazarlık konusu değildir**:

1. **Tanı dili yok.** Sonuç "olası durum", "ön tarama", "ilk fikir" olarak anlatılır. "Teşhis", "çocuğunuzda X var", "kesin", "tedavi" yazılmaz.
2. **Uyarı her yerde.** Home ve Info'da `Disclaimer`, Result'ta `NotADiagnosis` kutusu. Yeni sonuç/bilgi ekranı da `Disclaimer` içerir; mevcut uyarılar kaldırılmaz.
3. **Doktora yönlendirme.** Ciddi belirtiler için hekime başvurma önerisi (`info_whenDoctorText`) korunur.
4. **İlaç / tedavi önerisi yok.** Bilgi kartları yalnızca "nasıl görünür" ve "ne zaman doktora"; ilaç adı, doz, ev tedavisi yazılmaz.
5. **Olasılık dürüst gösterilir.** İlk 3 sınıf; yüzde yuvarlanır ama şişirilmez. Kalite düşükse kullanıcı önce Quality'yi görür. Isı haritası gerçek sonuçta yalnızca sunucu gönderdiyse; mock'ta "örnek veri" etiketiyle.
6. **Fotoğraf izinsiz saklanmaz.** Analiz için `AppConstants.baseUrl`'e gider, sunucu saklamaz. Hesapta (Firestore) yalnızca açık rıza verenin fotoğrafı durur; rıza geri alınınca silinir. Analitik ya da başka üçüncü taraf servis eklenmez.
7. **Kaynak belirtilir.** `common_datasetSource` ("DermoPed veri seti (CC BY 4.0)") Info'da kalır.

Tıbbi içerik (`tr.json` → `condition_*`) değiştirilirken yalnızca görünüm tarifi yapılır; emin olunmayan tıbbi bilgi eklenmez.

---

## 8. View'da Logic Yok

View ve widget'lar **yalnızca** gösterir ve cubit metodunu çağırır:

| View / widget'ta serbest | View / widget'ta yasak → nereye |
|---|---|
| `BlocProvider(create:)`, `BlocBuilder` / `BlocSelector` / `BlocListener` | Servis çağrısı (`DIManager.apiService...`) → cubit |
| `context.read<XCubit>().method()` | `try / catch`, hata mesajı üretimi → cubit + `ErrorMessageMapper` |
| Typed route push / go / pop | Liste filtreleme, sıralama, tarih hesabı → state getter'ı ya da `utils/formatters` |
| Layout hesabı (`LayoutBuilder`, oran) | `DateTime.now()` ile iş kuralı → state / cubit |
| `switch (state.status)` ile 4 durum | `setState` ile domain veri / loading bayrağı → cubit |

- Ekran kapsamlı UI durumu bile (ör. Fotoğraf / Isı haritası seçimi) küçük bir cubit'tedir (`ResultCubit`); `StatefulWidget` yalnızca controller / animasyon için.
- Navigasyon kararı cubit'te değil view'dadır, ama **veri** cubit'ten gelir (`CaptureState.pending`).
- Cubit kalıbı, hata yönetimi ve `isClosed` kontrolü: `dermoped-data` § 11.4.

---

## 12. Test

`test/widget_test.dart` saf mantığı test eder: `conditions`, `QualityReport` getter'ları, `ApiService.parse`, `ErrorMessageMapper.keyFor`, `HistoryCubit` + `HistoryState` filtreleri. `test/history_storage_test.dart` geçici klasörle `HistoryStorageService` (kaydet/oku, bozuk dosya, eksik fotoğraf, dosya temizliği) ve kalıcı `HistoryCubit` (yeniden açılış, `clear`, 50 sınırı) test eder.

- `product/models/`, `product/services/` (ayrıştırma), `utils/` ya da bir cubit'in **saf** mantığı değişirse test eklenir/güncellenir.
- Çeviri gerektiren getter'lar **anahtar** döner (`badgeKey`), test anahtarı karşılaştırır; `.tr()` yalnızca widget'ta çağrılır.
- Ekranlar için widget testi zorunlu değil; elle smoke test (§ 14).

---

## 13. Kontrol Listesi

**Yapı** (bu skill)
1. Dosya ≤ 300 satır; `build()` ≤ 80; `part` yok
2. Feature blueprint'e uygun (`cubit/` `view/` `widget/`); 2+ feature'daki parça `product/components/`
3. `final class`, `const` kurucu + `super.key`; method-widget yok; `View` suffix'i
4. Identifier İngilizce; `///` yorumu kısa ve Türkçe

**Sabit & metin** (`dermoped-ui` § 6, bu skill § 14)
5. Çıplak sayı yok: UI ölçüsü token, iş kuralı `AppConstants`, oran `AppRatios`
6. `Color(0x...)`, `TextStyle(...)`, `EdgeInsets.*(sayı)`, `BorderRadius.circular(sayı)`, `SizedBox(height: sayı)` yok
7. Kullanıcıya görünen hiçbir string literal yok; hepsi `LocaleKeys.*.tr()`; yeni anahtar `tr.json`'da

**State & akış** (bu skill § 8, `dermoped-data` § 11)
8. View'da servis / try-catch / filtreleme yok; cubit var
9. Her async cubit metodu `on Object catch (e, st)` + `debugPrint` + `ErrorMessageMapper`; `if (isClosed) return;`
10. `http` / `image_picker` yalnızca servislerde; servis `DIManager` üzerinden
11. Navigasyon typed route (`XRoute().push / go / pushReplacement`, `context.pop()`); `Navigator`, string path yok

**Tıbbi içerik** (§ 7)
12. Tanı / tedavi dili yok; uyarılar ve doktora yönlendirme duruyor
13. Fotoğraf yalnızca model sunucusuna, rıza varsa kullanıcının hesabına gidiyor

**Doğrulama**
14. `dart format`, `flutter analyze`, `flutter test` temiz; generated kod senkron
15. Elle smoke test (§ 14)

---

## 14. Smoke Test ve Komutlar

Değişikliğe göre elle denenecek akışlar (mock modda):

- Home → Capture → **galeriden** seç → (çift bayt sayılı görsel) Result → Info (yer imi) → geri
- Home → Capture → (tek bayt sayılı görsel) Quality → "Yeniden çek" (Capture'da Netlik turuncu) / "Yine de devam et"
- Result: Fotoğraf / Isı haritası, "örnek veri" etiketi, "Kaydet" ↔ "Kaydedildi", "Yeni tarama"
- History: boş durum, "Tamamlanmadı" satırı → Quality → "Yeniden çek" → Capture; filtreler; alt menü
- History kalıcılık: tarama yap → uygulamayı tamamen kapat / aç (geçmiş duruyor); satırı sola kaydır (siliniyor, açılışta da yok); çöp kutusu → "Vazgeç" / "Sil" (boşalınca ikon kayboluyor)
- Capture: kamera çevirme, seçim iptali (ekran takılmıyor), hata snackbar'ı

> Mock modda kalite sonucu görüntünün bayt sayısına göre değişir (`sharpnessOk: imageBytes.length.isEven`).

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run easy_localization:generate -S assets/locales -O lib/product/init/localization -f keys -o locale_keys.g.dart
dart format lib test
flutter analyze
flutter test
flutter run
```

### 14.1 Localization

- Tüm kullanıcı metinleri `assets/locales/tr.json`'da; kodda `LocaleKeys.<key>.tr()`. Parametre `{}` ile: `LocaleKeys.history_count.tr(args: ['3'])`.
- Anahtar biçimi **`feature_camelCase`** (tek alt çizgi): `home_title`, `quality_badgeBlurry`, `errors_timeout`, `condition_chickenpoxName`, `tag_viral`. Genel kelimeler `common_*`.
- Model / state getter'ları metin değil **anahtar** döner; `.tr()` widget'ta.
- Yeni anahtar: `tr.json` → generate komutu → `dart format lib/product/init/localization/locale_keys.g.dart`. Kullanılmayan anahtar silinir.
- Log, `debugPrint` ve exception mesajları lokalize edilmez.
- İkinci dil eklenirse `LocalizationManager.supportedLocales` ve yeni JSON; anahtar setleri birebir eşit olmalı.
