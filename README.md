# DermoPed (dermi)

DermoPed veri setiyle eğitilen modelin arayüzü: çocuklarda sık görülen 9 cilt
durumu için fotoğraftan ön tarama. Data Science dersi projesi; tıbbi tanı aracı değildir.

> **In English:** Dermi is a Flutter app that gives a first screening for nine common skin
> conditions in children from up to three photos. A FastAPI server runs a DINOv2 + SVM model
> trained on the public DermoPed dataset and returns the top three classes with a heatmap. We tested
> it on patients the model had never seen: 54% accuracy with three photos, and the correct class is in
> the top three for 83% of patients. It is a course project, not a diagnostic tool.
> Training details: [ml/README.md](ml/README.md).

**Ekip:** Sudenaz Metin · Sevdenur Arduç · Melike Başkan

| Ana sayfa | Fotoğraf ekleme | Sonuç ve ısı haritası | "Emin değil" uyarısı |
|:---:|:---:|:---:|:---:|
| <img src="docs/screens/home.png" width="190" alt="Dermi ana sayfası"> | <img src="docs/screens/capture.png" width="190" alt="Üç fotoğraf eklenmiş kamera ekranı"> | <img src="docs/screens/result.png" width="190" alt="Isı haritası ve en olası 3 durum"> | <img src="docs/screens/uncertain.png" width="190" alt="Modelin emin olmadığı sonuç ekranı"> |

Görseller demo videosundan alındı: ekranlar uygulamanın kodundan yeniden çizildi, sonuçlar gerçek
modelin cevabıdır. Üçüncü ekranda model doğru bildi (ürtiker). Dördüncüde yanıldı: gerçek durum su
çiçeğiydi ve uygulama emin olmadığını söyledi.

| Klasör | İçerik |
|---|---|
| `lib/` | Flutter uygulaması (Dermi) |
| `server/` | FastAPI model sunucusu: tahmin, kalite kontrolü, ısı haritası ([server/README.md](server/README.md)) |
| `ml/` | Veri hazırlama, eğitim, sonuçlar ([ml/README.md](ml/README.md)) |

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
  features/                   auth, home, capture, quality, result, info, history, account (cubit / view / widget)
  product/
    components/               ortak UI (PillButton, ScreenHeader, Sticker, AppCard, ...)
    data/conditions.dart      9 sınıf (anahtar + LocaleKeys) ve modelStats
    init/                     di/, localization/, router/, theme/
    models/                   ClassScore, QualityReport, ScanResult, HistoryEntry
    services/                 ApiService (mock / gerçek), CameraService (canlı kamera), ImagePickerService, AuthService (Firebase girişi), HistoryStorageService (cihazda geçmiş), CloudHistoryStore (hesapta geçmiş)
    utils/                    constants/, enums/, error/, formatters/
assets/locales/tr.json        tüm kullanıcı metinleri
```

Ayrıntılı kurallar: `.claude/CLAUDE.md` ve `.claude/skills/`.

## Gerçek modelle çalıştırmak

Varsayılan mod **mock**'tur: sunucuya gitmeden örnek sonuç gösterir. Gerçek model için önce
sunucuyu başlat ([server/README.md](server/README.md)), sonra uygulamayı şöyle aç:

| Nerede | Komut |
|---|---|
| Android emülatörü | `flutter run --dart-define=USE_MOCK=false` |
| Chrome | `flutter run -d chrome --dart-define=USE_MOCK=false` |
| Gerçek telefon | `flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=http://BILGISAYAR_IP:8000` |

VS Code'da aynı seçenekler `.vscode/launch.json` içinde hazır. Sunucunun cevabı:

```json
{
  "top3": [{"class": "chickenpox", "prob": 0.72}],
  "uncertain": false,
  "photo_count": 3,
  "quality": {"brightness_ok": true, "sharpness_ok": false, "contrast_ok": true},
  "heatmap_png_base64": "..."
}
```

Sınıf adları veri setindeki klasör adlarıyla aynı olmalı (ör. `viral_exanthema`).

## Model ve sonuçlar

Hasta bazlı 3 katlı çapraz doğrulama, 229 hasta, 8 yöntem. En iyi yöntem DINOv2 + SVM
(kırpıntı başına accuracy 0,459, macro F1 0,328); uygulamada da bu yöntem çalışır.
Modelin hiç görmediği hastalarda uygulamanın başarısı:

| Fotoğraf sayısı | Accuracy | Macro F1 | Doğru sınıf ilk 3'te |
|---|---|---|---|
| 1 | 0,486 | 0,332 | 0,794 |
| 3 | 0,536 | 0,354 | 0,827 |
| Hastanın hepsi | 0,590 | 0,441 | 0,843 |

Karşılaştırma: hep en büyük sınıfı söylemek 0,328, hep en büyük üç sınıfı söylemek 0,729 verir.
Ayrıntılar: [ml/README.md](ml/README.md).

## Giriş ve veriler

- Firebase Authentication (e-posta / şifre) ya da hesapsız **misafir** kullanım.
- Kayıtta aydınlatma metni ve ayrı bir açık rıza kutusu vardır (`lib/product/data/legal_texts.dart`).
  Hesap açmak için rıza gerekir; rıza vermeyen uygulamayı misafir olarak kullanır.
- Rıza verenin taramaları (fotoğraflar, ısı haritası, sonuç, tarih) Firestore'da
  `users/{uid}/scans` altında saklanır; misafirin ve rızasını geri alanın taramaları yalnızca
  cihazda kalır. Kurallar: `firestore.rules`.
- **Hesabım** ekranından onay geri alınabilir, hesap ve bütün veriler silinebilir.

## Durum

- [x] FastAPI sunucusu (`/predict`), gerçek model ve ısı haritası
- [x] Aynı lekenin 3 fotoğrafını birlikte analiz etme ve "emin değil" uyarısı
- [x] Bilgi kartındaki sayılar: `modelStats` (kaynak: `ml/results`)
- [x] Geçmişi kalıcı yapmak: cihazda dosya olarak (`HistoryStorageService`, en fazla 50 tarama)
- [x] iOS için Info.plist kamera ve galeri izin metinleri, Android kamera izni
- [x] Android'de http (https olmayan) sunucu için `usesCleartextTraffic`

## Lisans

- Kod: [MIT](LICENSE).
- Veri seti: [DermoPed](https://doi.org/10.5281/zenodo.20829589), CC BY 4.0. Veri seti bu
  repoda yoktur; yalnızca yukarıdaki ekranlarda birkaç fotoğrafı görünür (kırpıldı, birine ısı
  haritası eklendi). `server/model/dermi_head.npz` bu veriyle eğitilmiştir.
- DINOv2 ağırlıkları (Meta, Apache 2.0) repoda yoktur, sunucu ilk açılışta indirir.
