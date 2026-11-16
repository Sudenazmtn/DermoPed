---
name: dermoped-pr-check
description: DermoPed (dermi) PR / branch review — format, analyze, test ve generated kod senkronu kontrollerini çalıştırır, ardından DermoPed skill'lerinin (dermoped-flutter çekirdek + dermoped-ui / dermoped-data) yargı gerektiren kurallarını gözden geçirir (tıbbi metin dili ve uyarılar, magic number ve literal yasağı, LocaleKeys zorunluluğu, view'da logic yasağı, cubit/catch/isClosed kalıbı, sunucu sözleşmesi, sınıf anahtarları, typed route, dosya boyutu) ve önem derecesine göre gruplanmış Türkçe rapor üretir. Bir branch'i, PR numarasını ya da mevcut değişiklikleri kontrol etmek, review etmek veya "PR check" istendiğinde kullan.
---

# DermoPed PR Check

Bir PR'ı ya da mevcut değişiklikleri DermoPed kurallarına göre denetler. Kuralların kaynağı DermoPed skill'leridir: çekirdek [`dermoped-flutter`](../dermoped-flutter/SKILL.md) ve konuya göre [`dermoped-ui`](../dermoped-ui/SKILL.md), [`dermoped-data`](../dermoped-data/SKILL.md). Review'a başlamadan önce çekirdeği ve değişikliğin dokunduğu alanların skill'lerini yükle; § numaraları skill'ler arasında ortaktır.

Projede CI ve özel kural denetleyicisi yoktur; makine kontrolleri yerelde bu skill ile çalıştırılır, gerisi yargı ile.

**Varsayılan davranış: yalnızca raporla.** Kod değiştirme, commit atma ya da GitHub'a yorum yazma kullanıcı açıkça isterse yapılır. Commit ve push'u proje sahibi kendisi yapar.

---

## 1. Kapsamı belirle

| Girdi | Kapsam |
|---|---|
| Argüman yok | Mevcut branch + commit'lenmemiş değişiklikler, base `origin/main` |
| PR numarası | `gh pr view <N> --repo Sudenazmtn/DermoPed --json baseRefName,headRefName,title,body,files` |
| Branch adı | O branch, base `origin/main` |

- Önce `git fetch origin`.
- PR mevcut branch değilse **çalışma ağacını değiştirme**; scratchpad'de worktree aç: `git fetch origin pull/<N>/head:pr-<N> && git worktree add <scratchpad>/pr-<N> pr-<N>`, iş bitince `git worktree remove`.
- Değişen dosyalar: `git diff --name-status $(git merge-base origin/main HEAD)` (+ `git status`).
- Generated dosyalar (`*.g.dart`, `*.freezed.dart`, `locale_keys.g.dart`), `pubspec.lock` ve `linux/macos/windows` plugin registrant'ları yan üründür; içeriğini review etme, yalnızca kaynağıyla senkron mu bak.

## 2. Makine kontrolleri

Hepsini çalıştır, biri başarısız olsa da devam et:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

Model / state / route ya da `tr.json` değiştiyse generated kodun senkron olduğunu kontrol et. Bu adım dosya üretir; sonra `git status` ile fark var mı bak, fark varsa raporla ve geri al (`git checkout -- lib`):

```bash
dart run build_runner build --delete-conflicting-outputs
dart run easy_localization:generate -S assets/locales -O lib/product/init/localization -f keys -o locale_keys.g.dart && dart format lib/product/init/localization/locale_keys.g.dart
```

Hızlı taramalar (değişen dosyalarda; her sonuç bulgu adayıdır — bugün hepsi sıfırdır):

```bash
find lib -name '*.dart' ! -name '*.g.dart' ! -name '*.freezed.dart' | xargs wc -l | sort -rn | head   # § 4: 300 satır
grep -n "Color(0x" <dosyalar> | grep -v app_colors.dart                                 # § 6.2
grep -n "TextStyle(\|GoogleFonts" <dosyalar> | grep -v app_theme.dart                   # § 6.4
grep -nE "EdgeInsets\.(all|symmetric|only|fromLTRB)\([^A]" <dosyalar> | grep -v app_paddings.dart   # § 6.3
grep -nE "BorderRadius\.circular\([0-9]|SizedBox\((height|width): [0-9]|size: [0-9]" <dosyalar>     # § 6.3
grep -n "Text('" <dosyalar>; grep -n "tooltip: '" <dosyalar>; grep -n "label: '" <dosyalar>        # § 14.1
grep -n "Navigator\.\|context.push('\|context.go('" <dosyalar>                            # § 10
grep -n "package:http\|package:image_picker" <dosyalar> | grep -v product/services/      # § 11.1
grep -n "DIManager\.\|try {" lib/features/*/view lib/features/*/widget lib/product/components  # § 8
grep -n "\$e'\|e.toString()" <dosyalar>                                                   # § 11.6
```

## 3. Yargı gerektiren review

Değişen her dosyayı **tamamen** oku; yalnızca diff'e bakma.

**Tıbbi içerik ve güvenlik** (`dermoped-flutter` § 7) — en yüksek öncelik
- [ ] Tanı / kesinlik / tedavi dili yok (`tr.json` dahil).
- [ ] `Disclaimer` ve `NotADiagnosis` duruyor; yeni sonuç/bilgi ekranında uyarı var.
- [ ] Doktora yönlendirme metni korunmuş.
- [ ] Fotoğraf yalnızca `AppConstants.baseUrl`'e gidiyor; yeni analitik / bulut / üçüncü taraf yok.
- [ ] `modelStats` veya bilgi kartına eklenen sayı/bilginin kaynağı belli.

**Sabit & metin** (`dermoped-ui` § 6, `dermoped-flutter` § 14.1)
- [ ] Yeni sayı token'a / `AppConstants`'a taşınmış; ölçek dışı değer eklenmemiş; widget içi `static const` yalnızca o widget'a özgü.
- [ ] Görünen her metin `LocaleKeys` üzerinden; yeni anahtar `feature_camelCase`, `tr.json`'da, LocaleKeys üretilmiş; kullanılmayan anahtar yok.
- [ ] Model / state getter'ları anahtar dönüyor, `.tr()` widget'ta.

**State ve akış** (`dermoped-flutter` § 8, `dermoped-data` § 11.4)
- [ ] View / widget'ta servis çağrısı, `try/catch`, filtreleme, `DateTime.now()` iş kuralı yok.
- [ ] Cubit: her async metot `on Object catch (e, st)` → `debugPrint` → `ErrorMessageMapper`; `if (isClosed) return;`; çift tetikleme engelli.
- [ ] State freezed; `copyWith(null)` bilinçli; liste yerinde değiştirilmiyor.
- [ ] Ekran kapsamlı cubit `BlocProvider(create:)`; yeni global cubit gerekçeli ve DI + `app.dart`'ta.
- [ ] Navigasyon typed route; `$extra` taşıyan route'ta `redirect` var.
- [ ] Yeni paket eklenmişse proje sahibinin onayı var.

**Veri ve sözleşme** (`dermoped-data`)
- [ ] `http` / `image_picker` yalnızca servislerde; yeni servis DI'a kayıtlı.
- [ ] Sözleşme değiştiyse doc yorumu, README ve § 11.2 güncel; eksik alanlarda güvenli varsayılan.
- [ ] Sınıf anahtarları veri seti klasör adlarıyla aynı; sayı değiştiyse `AppConstants.conditionCount`, test, README, `tr.json` güncel.
- [ ] Servis hata yutmuyor; kullanıcı ham exception görmüyor.
- [ ] `useMock` / `baseUrl` değişikliği bilinçli.

**UI** (`dermoped-ui`)
- [ ] Ortak bileşenler kullanılmış (`PillButton`, `ScreenHeader`, `AppCard`, `ChoicePill`, `Sticker`, `AppSnackBar`); kopya yok.
- [ ] 2+ feature'da kullanılan parça `product/components/`'ta ve § 9.2 tablosunda.
- [ ] İkon butonlarında `tooltip`; özel dokunma alanlarında `Semantics`.
- [ ] Boş / yükleniyor / hata durumları ele alınmış.

**Yapı ve hijyen** (`dermoped-flutter` § 2–5)
- [ ] Feature blueprint; dosya ≤ 300, `build()` ≤ 80; method-widget yok; `final class`.
- [ ] `View` suffix'i; identifier İngilizce; `///` yorumları kısa ve Türkçe.
- [ ] Yeniden adlandırma/silme varsa `.claude/CLAUDE.md`, README ve skill atıfları güncel.

## 4. Rapor

Raporu Türkçe yaz. Her bulguda: tıklanabilir konum (`[dosya.dart:42](lib/.../dosya.dart#L42)`), kural (`§ x`), neden sorun olduğu (tek cümle), önerilen düzeltme (varsa tarife atıfla, ör. `dermoped-data` T3). Aynı kök nedenli bulguları birleştir; makine çıktısını olduğu gibi yapıştırma.

```
## PR Check — <branch / PR #N>

**Sonuç:** ❌ Bloklayıcı var | ⚠️ Düzeltilmeli | ✅ Hazır

| Kontrol | Sonuç |
|---|---|
| dart format | ✅ / ❌ |
| flutter analyze | ✅ / ❌ n sorun |
| flutter test | ✅ / ❌ |
| Generated kod | ✅ / ❌ / atlandı |

### Bloklayıcı
### Düzeltilmeli
### Öneri
(en fazla 5)
### Smoke test
(değişikliğe göre elle denenecek akışlar — `dermoped-flutter` § 14)
```

Seviyeler:
- **Bloklayıcı:** format / analyze / test hatası; senkronsuz generated kod; tıbbi güvenlik ihlali (§ 7); bozuk sunucu sözleşmesi ya da sınıf anahtarı; yutulan hata, çökme ya da takılan yükleniyor durumu; yanlışlıkla commit'lenen `useMock = false`.
- **Düzeltilmeli:** kural ihlali ama çalışıyor (literal sayı/renk/metin, view'da logic, eksik `isClosed`, ortak bileşen yerine kopya, 300 satırı aşma).
- **Öneri:** okunabilirlik ve küçük sadeleştirmeler.

Bulgu yoksa "Hazır" de ve neyi kontrol ettiğini tek satırla yaz.

## 5. İsteğe bağlı aksiyonlar (yalnızca istenirse)

- **Düzelt:** bulguları düzelt, § 2 kontrollerini tekrar çalıştır; commit atma (proje sahibi yapar).
- **GitHub'a yaz:** `gh pr review <N> --repo Sudenazmtn/DermoPed --comment --body-file <rapor.md>`. `--approve` / `--request-changes` yalnızca açıkça istenirse.
