# DermoPed (dermi) — Proje Rehberi

> Bu dosya projenin kısa kimlik kartıdır. Kodlama kuralları `.claude/skills/` altındaki DermoPed skill'lerindedir: çekirdek kurallar ve skill haritası [`skills/dermoped-flutter/SKILL.md`](skills/dermoped-flutter/SKILL.md); konuya göre `dermoped-ui`, `dermoped-data`; review için `dermoped-pr-check`.

---

## Proje Bilgisi

- **Ne:** DermoPed veri setiyle eğitilen bir modelin mobil arayüzü. Çocuklarda sık görülen **9 cilt durumu** için fotoğraftan **ön tarama** yapar.
- **Bağlam:** Data Science dersi projesi. **Tıbbi tanı aracı değildir**; arayüzdeki her metin buna göre yazılır (bkz. `dermoped-flutter` § 7).
- **Adlar:** Uygulamanın görünen adı **dermi** (`AppConstants.appTitle`), paket adı `dermo_ped`, veri seti **DermoPed**.
- **Platform:** Flutter, hedef iOS + Android (web/desktop klasörleri yalnızca iskelet).
- **Backend:** FastAPI model sunucusu (`POST /predict`). Kod `server/` içinde: DINOv2-base + SVM, en fazla 3 fotoğraf birlikte. Varsayılan mod mock'tur; gerçek model `--dart-define=USE_MOCK=false` ile açılır.
- **Hesap:** Firebase Authentication (e-posta / şifre) + misafir kullanım; rıza verenin taramaları Firestore'da.
- **State:** Cubit (`flutter_bloc`) + freezed state. Global cubit'ler: `AuthCubit`, `HistoryCubit`.
- **DI:** `get_it` — `DIManager` facade üzerinden erişim.
- **Routing:** GoRouter + `go_router_builder` (typed route'lar, `app_routes.g.dart`).
- **Localization:** `easy_localization` — yalnızca `tr`; `LocaleKeys` üretilir. Kodda hiçbir kullanıcı metni literal yazılmaz.
- **Serialization:** freezed + `json_serializable` (`ClassScore`, `QualityReport`).
- **Tema:** Material 3 (`material_ui` paketi; `package:flutter/material.dart` import edilmez), tek light tema; `AppColors` + `AppTheme.display / body` (Google Fonts: Bricolage Grotesque + DM Sans).
- **Sabitler:** Çıplak sayı yok — `AppConstants` (iş kuralları) + token sınıfları (`AppSizes`, `AppPaddings`, `AppRadius`, `AppIconSizes`, `AppFontSizes`, `AppRatios`, `AppDurations`, `AppAngles`, `AppColors`).
- **Linter:** `flutter_lints`.

---

## Klasör Haritası

```
lib/
├── main.dart                      # Bootstrap: EasyLocalization, DIManager.init
├── app.dart                       # MaterialApp.router + global AuthCubit / HistoryCubit
│
├── features/                      # Ekranlar; her biri cubit / view / widget
│   ├── auth/                      # Giriş / kayıt / misafir — AuthCubit (global), LoginCubit
│   ├── account/                   # Hesabım: çıkış, rıza, hesap silme — AccountCubit
│   ├── home/                      # 1 · Karşılama (cubit yok)
│   ├── capture/                   # 2 · Canlı kamera, en fazla 3 fotoğraf — CaptureCubit, CameraCubit
│   ├── quality/                   # 3 · Kalite kontrolü (cubit yok)
│   ├── result/                    # 4 · Sonuç + ısı haritası — ResultCubit
│   ├── info/                      # 5 · Durum bilgi kartı (cubit yok)
│   └── history/                   # 6 · Geçmiş — HistoryCubit (global, DI'da)
│
└── product/                       # Paylaşılan altyapı
    ├── components/                # Ortak UI: app_bar/, button/, display/, feedback/, input/, selector/, surface/
    ├── data/                      # conditions.dart (9 sınıf + modelStats), legal_texts.dart (KVKK)
    ├── init/
    │   ├── di/                    # DIManager, service_registration, cubit_registration
    │   ├── localization/          # LocalizationManager, locale_keys.g.dart
    │   ├── router/                # app_router.dart, app_routes.dart (+ .g.dart)
    │   └── theme/app_theme.dart
    ├── models/                    # ClassScore, QualityReport, ScanResult, HistoryEntry, ConditionInfo, AppUser
    ├── services/                  # ApiService, CameraService, ImagePickerService, AuthService, HistoryStore (cihaz / hesap)
    └── utils/
        ├── constants/             # AppConstants + token sınıfları
        ├── enums/                 # ViewStatus, HistoryFilter
        ├── error/                 # ApiException, ErrorMessageMapper
        ├── formatters/            # ScanDateFormat
        └── image/                 # FrameCropper, ImageShrinker

assets/locales/tr.json             # Tüm kullanıcı metinleri
```

## Ekran Akışı

```
Login ──(giriş / misafir)──► Home
Home ──► Capture ──(kalite uygun)──► Result ──► Info
  │         └──(kalite düşük)──► Quality ──(yine de devam)──► Result
  │                                 └──(yeniden çek)──► Capture
  └──► History ──(tamamlanan)──► Result
          ├──(tamamlanmadı)──► Quality ──(yeniden çek)──► Capture
          └── alt menü: Ana sayfa · Tara · Geçmiş
```

- Analiz edilen her tarama `HistoryCubit`'e yazılır; kalite düşükse "Tamamlanmadı", "Yine de devam et" ile tamamlanır.
- Result'taki **Kaydet** ve Info'daki yer imi `HistoryCubit.toggleSaved`; History'de **Tümü / Bu hafta / Kaydedilenler** filtreleri.
- Geçmiş rıza veren kullanıcıda hesapta (`CloudHistoryStore`, Firestore), diğerlerinde **yalnızca cihazda** kalıcıdır (`HistoryStorageService`), en fazla `AppConstants.historyLimit` tarama; History'de satır sola kaydırılınca silinir, başlıktaki çöp kutusu onayla tümünü temizler.
- Ekran tasarımlarının kaynağı: claude.ai'daki "DermoPed App Ekranları" tasarım tuvali (6 artboard).

---

## Kritik Komutlar

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / json / go_router
dart run easy_localization:generate -S assets/locales -O lib/product/init/localization -f keys -o locale_keys.g.dart
dart format lib test
flutter analyze
flutter test
flutter run
```

---

## Linter Notu

`analysis_options.yaml` yalnızca `flutter_lints` içerir. DermoPed skill'leri bunun üstüne proje kurallarını ekler (token/sabit zorunluluğu, LocaleKeys zorunluluğu, view'da logic yasağı, tıbbi metin dili). Bunları makine denetlemez; `dermoped-pr-check` ile gözden geçirilir.

## Açık İşler

README'deki "Durum" listesi güncel kaynaktır. Gerçek telefonda deneme bekliyor.
