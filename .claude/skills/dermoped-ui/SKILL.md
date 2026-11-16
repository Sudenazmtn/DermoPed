---
name: dermoped-ui
description: DermoPed (dermi) UI kuralları ve tarifleri: tasarım dili (mor/lime, sticker'lı, yuvarlak köşeli; kamera ekranı koyu), AppColors paleti ve literal yasağı, design token'ları (AppSizes, AppPaddings, AppRadius, AppIconSizes, AppFontSizes, AppRatios, AppAngles) ve magic number yasağı, AppTheme.display / body, ortak bileşen katmanı (product/components: PillButton, RoundIconButton, SquareIconButton, Sticker, ScanFrame, Disclaimer, AppSnackBar, ScreenHeader, ChoicePill, AppCard), widget kuralları, typed routing (go_router_builder), yeni ekran / widget / token / route tarifleri. Ekran, widget, renk, font, padding, buton, kart, ikon, route ya da görsel düzen yazarken veya değiştirirken kullan (UI, tasarım, ekran, widget, stil, renk, buton, route, navigation; screen, widget, styling, layout).
---

# DermoPed — UI, Token ve Routing

Bu skill `dermoped-flutter` çekirdek kurallarının parçasıdır; çekirdek kurallar (yapı, dosya boyutu, isimlendirme, view'da logic yasağı, tıbbi metin, kontrol listesi) her zaman geçerlidir.

**Kapsam:** § 6 (tasarım dili ve token'lar), § 9 (widget ve ortak bileşen katmanı), § 10 (routing).

---

## 6. Tasarım Dili ve Token'lar

### 6.1 Genel Felsefe
- **Genç, sıcak, güven veren:** mor (`violet`) ana renk, lime vurgu, eğik "sticker" etiketler, büyük yuvarlak köşeler.
- **Light tema:** zemin `AppColors.bg` (`ThemeData.scaffoldBackgroundColor`). Dark mode yok.
- **İstisna:** Capture (kamera) ekranı bilinçli olarak koyudur: `Scaffold(backgroundColor: AppColors.dark)` + `darkCard` yüzeyler + `darkText`.
- Diğer ekranlar `Scaffold.backgroundColor` vermez.

### 6.2 Renk Paleti (`lib/product/utils/constants/app_colors.dart`)

| Rol | Sembol |
|-----|--------|
| Zemin / ana metin / ikincil metin | `bg`, `ink`, `muted`, `mutedSoft` |
| Ana renk ailesi | `violet`, `violetSoft`, `violetBar`, `violetTint` |
| Vurgu | `lime` |
| Uyarı | `amber`, `amberSoft`, `amberInk` |
| Uygun | `green`, `greenSoft`, `greenDot` |
| Koyu ekran | `dark`, `darkCard`, `darkText` |
| Yarı saydam | `whiteGlass`, `whiteGlassSoft`, `whiteTrack`, `inkOverlay`, `darkOverlay`, `darkOverlayStrong` |
| Alt menü | `navActive`, `navInactive` |
| Karşılama çizimi | `skinLight`, `skinDark`, `skinSpot`, `skinSpotDeep` |
| Isı haritası | `heatSample` + `heatSampleStops`, `heatLegend` |
| Şeffaf | `transparent` (`Colors.transparent` doğrudan yazılmaz) |

**Kural:** `Color(0x...)` literal'i yalnızca `app_colors.dart`'ta. Yeni renk rol adıyla eklenir (`violetTint`, hex değil).

### 6.3 Magic Number Yok

`0`, `1` (index, `i == 0`, `clamp`) dışındaki her sayı bir sabitten gelir:

| Token | Ne için | Örnek |
|---|---|---|
| `AppSizes` | Boşluk ölçeği (`xxxs` 2 … `mega` 24) + bileşen ölçüleri (`touch` 44, `button` 56, `shutter` 84, `heroMax` 300, `resultImage` 290…) | `SizedBox(height: AppSizes.huge)` |
| `AppPaddings` | Tek eksenli temel sabitler; kombinasyon `+` ile | `AppPaddings.horizontalXL + AppPaddings.verticalM`, ekran kenarı `AppPaddings.screen + AppPaddings.bottomGiant` |
| `AppRadius` | Köşe (`double` + `BorderRadius`): `tiny` 12 … `panel` 32, `full` 999 | `borderRadius: AppRadius.allImage` |
| `AppIconSizes` | `tiny` 14, `small` 15, `chip` 18, `standard` 20, `large` 22 | |
| `AppFontSizes` | `tag` 11 … `conditionTitle` 44; yalnızca `AppTheme.display / body` ile | `AppTheme.body(AppFontSizes.bodyLarge)` |
| `AppRatios` | Oran, opaklık, `height` / `letterSpacing`, flex | `AppRatios.lineHeightParagraph`, `AppRatios.heatmapOpacity` |
| `AppAngles` | Sticker eğimleri | `degrees: AppAngles.tiltLeft` |
| `AppDurations` | Süreler | `AppDurations.apiTimeout` |
| `AppConstants` | İş kuralları (`conditionCount`, `weekDays`, `imageMaxWidth`, `useMock`, `baseUrl`…) | |

- Widget dosyasında yerel `static const double` yalnızca **o widget'a özgü** ve başka yerde anlamı olmayan değerler için (`_halfTurn`, `Alignment` sabitleri, `_Spot` oranları); ölçü / boşluk / köşe / font için token zorunlu.
- Ölçek dışı yeni değer (ör. 13, 17) eklenmez: en yakın adım kullanılır. Bileşene özgü ölçü anlamlı adla `AppSizes`'a eklenir (`navItemHeight`, `legendBar`).

### 6.4 Tipografi

`TextStyle(...)`, `fontSize:` ve `GoogleFonts.*` yalnızca `app_theme.dart`'ta. Metin stili:

```dart
AppTheme.display(AppFontSizes.hero, height: AppRatios.lineHeightHeading, letterSpacing: AppRatios.letterSpacingHero)
AppTheme.body(AppFontSizes.bodyLarge, color: AppColors.muted, height: AppRatios.lineHeightParagraph)
```

| Kullanım | Boyut |
|---|---|
| Büyük sayfa başlığı | `conditionTitle` Info, `pageTitle` History, `hero` Home, `headline` Quality |
| Kart / bölüm başlığı | `cardTitle`, `sectionTitle` |
| Ekran üst başlığı | `headerTitle` (ScreenHeader) |
| Buton / etiket | `button`, `label` |
| Gövde | `body`, `bodyLarge` |
| Küçük not / hap | `caption`, `small`, `tag` |

Tek satırlık hap etiketlerde `height: AppRatios.lineHeightLabel`.

---

## 9. Widget ve Ortak Bileşen Katmanı

### 9.1 Yapı
- Dosya başına 1 public `final class` widget; yardımcılar aynı dosyada `_Private`.
- Widget = sınıf; `Widget _buildX()` yok.
- `const` kurucu + `super.key`; alanlar `final`.
- Widget domain verisi tutmaz, servis çağırmaz; cubit'i `context.read` ile çağırır, `BlocBuilder` / `BlocSelector` ile okur (`dermoped-flutter` § 8).
- Metin `LocaleKeys.*.tr()`; widget parametresi metinse **anahtar** alınır (`titleKey`, `textKey`) ve içeride `.tr()` çağrılır (ör. `ScreenHeader`, `Disclaimer`, `InfoSectionCard`). Hazır metin (çevrilmiş, parametreli) geçiliyorsa `label` / `text`.

### 9.2 Ortak Bileşenler (`lib/product/components/`)

Aynı ihtiyaç için yeni widget yazmadan önce buraya bak:

| Bileşen | Dosya | Kullanım |
|---|---|---|
| `PillButton` | `button/pill_button.dart` | Tam genişlik hap; `label`, `onTap`, `icon`, `background`, `foreground`, `height`, `fontSize`. İkincil: `background: AppColors.transparent, foreground: AppColors.violet, height: AppSizes.buttonCompact` |
| `RoundIconButton` | `button/round_icon_button.dart` | 44×44 yuvarlak (geri, geçmiş, yer imi); `tooltip` zorunlu |
| `SquareIconButton` | `button/square_icon_button.dart` | 52×52 koyu kare (kamera ekranı) |
| `Sticker` | `display/sticker.dart` | Eğik hap etiket; `degrees: AppAngles.*`, `size: AppFontSizes.*`, `icon` |
| `ScanFrame` | `display/scan_frame.dart` | Lime köşe çerçevesi; `corner`, `radius` |
| `Disclaimer` | `feedback/disclaimer.dart` | "Tanı yerine geçmez" satırı; `textKey`, `showIcon` |
| `AppSnackBar` | `feedback/app_snack_bar.dart` | `AppSnackBar.error(context, msg)`; feature `ScaffoldMessenger` çağırmaz |
| `ScreenHeader` | `app_bar/screen_header.dart` | Geri + ortalanmış başlık + `trailing`; `titleKey`, `backTooltipKey`, `dark` |
| `ChoicePill` | `selector/choice_pill.dart` | Seçili olunca koyulaşan hap (Result görünüm seçici, History filtreleri) |
| `AppCard` | `surface/app_card.dart` | Yuvarlak köşeli düz kart; `color`, `padding`, `radius`. Kart gibi `Container(decoration:)` yazılmaz |

- Bir widget **2+ feature'da** kullanılmaya başlarsa `product/components/<tür>/` altına taşınır ve bu tablo güncellenir.
- Özel dokunma alanları (`InkWell` + `Container`) `Semantics(button: true, label: ...)` ile sarılır; her ikon butonunda Türkçe `tooltip`.

### 9.3 Ekran İskeleti

```dart
/// <n> · <Ekran adı>
final class XView extends StatelessWidget {
  const XView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(                      // cubit'i varsa
      create: (_) => XCubit(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(                     // ya da ListView(padding: ...)
            padding: AppPaddings.screen + AppPaddings.bottomGiant,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ScreenHeader(titleKey: LocaleKeys.x_title),
                SizedBox(height: AppSizes.giant),
                // widget/ altındaki parçalar
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

- **Yükleniyor / boş / hata:** yükleniyor göstergesi içerik alanında (`CapturePreview`), boş durum `HistoryEmpty`, hata `AppSnackBar.error` ile `BlocListener`'dan (`CaptureView`). Cubit `ViewStatus` kullanıyorsa view dört durumu da ele alır.
- Görseller `Image.memory(bytes, fit: BoxFit.cover)` + `ClipRRect(AppRadius.allImage)`.

---

## 10. Navigation / Routing

Route tanımları `lib/product/init/router/app_routes.dart` (`@TypedGoRoute`, `go_router_builder`); generated `app_routes.g.dart`. Tüm ekranlar `HomeRoute`'un alt route'udur.

```dart
// ✅
const CaptureRoute().push<void>(context);
ResultRoute($extra: result).push<void>(context);
ResultRoute($extra: result).pushReplacement(context);
const CaptureRoute().go(context);            // yığın: Home + Capture
context.pop();

// ❌
Navigator.of(context).push(MaterialPageRoute(...));
context.push('/result');
```

- Ekrana nesne taşıma `$extra` ile (`ScanResult`). Web yenilemesinde kaybolur: route `redirect` ile `null` → Home.
- Basit parametreler path (`InfoRoute(conditionKey:)`) ya da query (`QualityRoute(fromHistory:)`) olarak.
- Yeni route sonrası `build_runner` çalıştırılır.

---

## Tarifler

### T1. Yeni ekran

Referans: cubit'li `lib/features/capture/`, cubit'siz `lib/features/quality/`.

1. `lib/features/<ad>/view/<ad>_view.dart` → `final class XView`, başına `/// <n> · <Ad>` yorumu; iskelet § 9.3.
2. Durumu varsa `cubit/<ad>_cubit.dart` + `cubit/<ad>_state.dart` (freezed) — `dermoped-data` § 11.4 kalıbı.
3. Parçalar `widget/` altında; 2+ ekranda kullanılacaksa `product/components/`.
4. Metinler `tr.json`'a `feature_camelCase` anahtarıyla; LocaleKeys üret.
5. Route: `app_routes.dart`'a `TypedGoRoute<XRoute>` + sınıf; `build_runner`.
6. Sonuç veya sağlık bilgisi gösteriyorsa `Disclaimer` ekle.
7. `.claude/CLAUDE.md` ve `README.md`'deki ekran listesini / akışını güncelle.

### T2. Yeni ortak bileşen

1. `lib/product/components/<tür>/<ad>.dart`, tek public `final class`, kısa `///` yorumu.
2. Görünüm token'lardan; metin parametresi anahtar (`xKey`) ya da hazır metin.
3. § 9.2 tablosuna ekle.

### T3. Değer token'da yoksa

1. Önce en yakın ölçek adımını kullan.
2. Bileşene özgü ölçü ise `AppSizes`'a anlamlı adla; oran → `AppRatios`, süre → `AppDurations`, açı → `AppAngles`, renk → `AppColors`, font → `AppFontSizes`, iş kuralı → `AppConstants`.
3. Yeni `AppPaddings` / `AppRadius` üyesi adı değerden türetilir (`horizontalXL`, `allImage`); kombinasyon yerine `+`.

### T4. Yeni route

Referans: `app_routes.dart` içindeki `InfoRoute`.

1. `HomeRoute`'un `routes:` listesine `TypedGoRoute<XRoute>(path: 'x/:param')`.
2. `final class XRoute extends GoRouteData with $XRoute`; parametreler kurucu alanı; nesne `$extra` (nullable + `redirect`).
3. `dart run build_runner build --delete-conflicting-outputs`; kullanım `XRoute(...).push<void>(context)`.
