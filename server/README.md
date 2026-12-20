# Dermi model servisi

Flutter uygulamasının (`lib/product/services/api_service.dart`) beklediği sözleşmeyi uygular:

- `POST /predict` — multipart, `file` alanı 1-5 kez (aynı lekenin fotoğrafları) → `top3`,
  `uncertain`, `photo_count`, `quality`, `heatmap_png_base64`
- `GET /health` — servis ve model durumu

> Bu bir tanı aracı değildir. Ders projesi prototipidir; doğruluğu sınırlıdır: modelin hiç görmediği
> hastalarda tek fotoğrafla %49, 3 fotoğrafla %54 (doğru sınıf %83 oranında ilk 3 tahminin içinde).

## 1. Kurulum (bilgisayarında, bir kez)

```powershell
cd C:\Users\Hp\Desktop\dermo_ped\server
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## 2. Model

Ek bir şey indirmen gerekmez:

- `model/dermi_head.npz` (SVM, ~8 MB) repodadır.
- DINOv2-base ağırlıkları (~350 MB) sunucu **ilk** açıldığında Hugging Face'ten iner ve
  `model/cache/` klasöründe kalır. İlk açılış internet ister, sonrakiler istemez; sunumdan önce
  bir kez çalıştır.

`model/classes.json` sınıf sırasını içerir, değiştirme. Eski `model/model.pt` artık kullanılmaz.

## 3. Çalıştır

```powershell
uvicorn app:app --host 0.0.0.0 --port 8000
```

Kontrol: tarayıcıda `http://localhost:8000/health` → `{"status":"ok", ...}`.
Etkileşimli deneme: `http://localhost:8000/docs`.

## 4. Uygulamayı bağla

Kod değiştirmene gerek yok, uygulamayı bayraklarla çalıştır (ya da VS Code'daki hazır seçenekleri kullan):

```powershell
flutter run --dart-define=USE_MOCK=false                 # Android emülatörü
flutter run -d chrome --dart-define=USE_MOCK=false       # Chrome
flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=http://BILGISAYAR_IP:8000   # telefon
```

Gerçek telefonda: telefon ve bilgisayar aynı Wi-Fi'de olmalı, Windows Güvenlik Duvarı 8000 portuna
izin vermeli. IP için `ipconfig`. Sunucu tarayıcıdan yalnızca `localhost` / `127.0.0.1` adreslerine
izin verir (CORS).

## 5. Modeli yeniden eğitmek

`ml/app_model.py` (`features` → `evaluate` → `train`) yeni bir `dermi_head.npz` üretir. Flutter kodu
değişmez.

## Nasıl çalışır / sınırlılıklar

- **Eğitim ve uygulama arasındaki fark:** SVM, 256×256 yakın plan cilt yamalarıyla eğitildi.
  Servis fotoğrafın **merkez karesini** alıp 224×224'e getirir. Geniş çekilmiş fotoğraflarda sonuçlar
  daha kötü olabilir; kullanıcıya cilde yakın çekim önerilmesi doğru olur.
- **Çoklu fotoğraf:** her fotoğraf ayrı değerlendirilir, olasılıkların ortalaması döner.
- **Emin değil:** en yüksek olasılık 0,40'ın altındaysa `uncertain: true`. 3 fotoğraflı testte üstünde
  doğruluk %70, altında %41'dir (`ml/results/app_model_by_photo_count.csv`).
- **Kalite kontrolü:** veri setinin üç ölçütü (ortalama parlaklık, Laplacian varyansı, RMS kontrast).
  Sınırlar, eğitimdeki kırpıntıların %1-%99 aralığıdır. Veri setinin kendi eşikleri daha sıkıydı ama
  uyarı verdiği fotoğraflarda doğruluk neredeyse aynıydı. Telefon fotoğraflarında ayrıca doğrulanmadı.
- **Isı haritası:** dikkat x gradyan (Chefer vd. 2021), ilk fotoğraf ve en olası sınıf için. Analiz
  edilen merkez kare dışındaki alan şeffaf kalır. Kapatmak için `POST /predict?heatmap=false`.
- **Gizlilik:** servis fotoğrafı diske yazmaz, yalnızca bellekte işler.
