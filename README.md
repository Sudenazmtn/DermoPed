# DermoPed (dermi)

DermoPed veri setiyle eğitilen modelin arayüzü: çocuklarda sık görülen 9 cilt
durumu için fotoğraftan ön tarama. Data Science dersi projesi; tıbbi tanı aracı değildir.

## Çalıştırmak

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Çeviri anahtarı eklediysen:

```
dart run easy_localization:generate -S assets/locales -O lib/product/init/localization -f keys -o locale_keys.g.dart
```

## Yapı

- **State:** Cubit (`flutter_bloc`) + freezed · **DI:** `get_it` (`DIManager`) · **Routing:** go_router (typed) · **Dil:** easy_localization (`assets/locales/tr.json`)
- Sayılar `AppConstants` ve token sınıflarından, metinler `LocaleKeys`'ten gelir; ekranlarda logic yoktur.

```
lib/
  main.dart / app.dart        bootstrap, MaterialApp.router
  features/                   home, capture, quality, result, info, history (cubit / view / widget)
  product/
    components/               ortak UI (PillButton, ScreenHeader, Sticker, AppCard, ...)
    data/conditions.dart      9 sınıf (anahtar + LocaleKeys) ve modelStats
    init/                     di/, localization/, router/, theme/
    models/                   ClassScore, QualityReport, ScanResult, HistoryEntry
    services/                 ApiService (mock / gerçek), ImagePickerService, HistoryStorageService (cihazda geçmiş)
    utils/                    constants/, enums/, error/, formatters/
assets/locales/tr.json        tüm kullanıcı metinleri
```

Ayrıntılı kurallar: `.claude/CLAUDE.md` ve `.claude/skills/`.

## Modeli bağlamak

`lib/product/utils/constants/app_constants.dart` içinde `useMock = false` yap ve
`baseUrl`'i FastAPI sunucusunun adresine çevir. Beklenen cevap:

```json
{
  "top3": [{"class": "chickenpox", "prob": 0.72}],
  "quality": {"brightness_ok": true, "sharpness_ok": false, "contrast_ok": true},
  "heatmap_png_base64": "..."
}
```

Sınıf adları veri setindeki klasör adlarıyla aynı olmalı (ör. `viral_exanthema`).

## Yapılacaklar

- [ ] FastAPI sunucusu (`/predict`) ve gerçek model
- [ ] Bilgi kartındaki sayılar: `modelStats` (product/data/conditions.dart)
- [x] Geçmişi kalıcı yapmak: cihazda dosya olarak (`HistoryStorageService`, en fazla 50 tarama)
- [x] iOS için Info.plist kamera ve galeri izin metinleri
- [x] Android'de http (https olmayan) sunucu için `usesCleartextTraffic`
