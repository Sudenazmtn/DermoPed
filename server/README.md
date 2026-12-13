# Dermi model servisi

Flutter uygulamasının (`lib/product/services/api_service.dart`) beklediği sözleşmeyi uygular:

- `POST /predict` — multipart, alan adı `file` → `top3`, `quality`, `heatmap_png_base64`
- `GET /health` — servis ve model durumu

> Bu bir tanı aracı değildir. Ders projesi prototipidir; doğruluğu sınırlıdır
> (tek fotoğrafta ~%44 accuracy, macro-F1 ~0,30).

## 1. Kurulum (bilgisayarında, bir kez)

```powershell
cd C:\Users\Hp\Desktop\dermo_ped\server
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## 2. Model dosyası

Drive'dan `MyDrive/DermoPed/checkpoints/effb0_fold1.pt` dosyasını indir ve şuraya koy,
**adını `model.pt` yap**:

```
server/model/model.pt
```

`server/model/classes.json` sınıf sırasını içerir (eğitimdeki etiket sırasıyla aynıdır, değiştirme).

## 3. Çalıştır

```powershell
uvicorn app:app --host 0.0.0.0 --port 8000
```

Kontrol: tarayıcıda `http://localhost:8000/health` → `{"status":"ok", ...}`.
Etkileşimli deneme: `http://localhost:8000/docs`.

## 4. Flutter'a bağla

`lib/product/utils/constants/app_constants.dart` içinde:

- `useMock = false` yap.
- `baseUrl`:
  - Android emülatörü: `http://10.0.2.2:8000` (varsayılan)
  - Gerçek telefon: `http://<bilgisayarın-yerel-IP'si>:8000` (telefon ve bilgisayar aynı Wi-Fi'de olmalı;
    Windows Güvenlik Duvarı 8000 portuna izin vermeli). IP için `ipconfig`.
- Android'de düz HTTP için `android/app/src/main/AndroidManifest.xml` içindeki `<application>` etiketine
  `android:usesCleartextTraffic="true"` eklenmesi gerekebilir (geliştirme için).

## 5. Modeli sonradan değiştirmek

Yeni bir model eğitirsen (aynı EfficientNet-B0 mimarisi, 9 sınıf) yalnızca `server/model/model.pt`
dosyasını değiştir ve servisi yeniden başlat. Flutter kodu değişmez.
Farklı bir mimari kullanırsan `load_model()` ve `predict_with_cam()` güncellenmelidir.
Başka bir dosya yolu için: `DERMI_MODEL` ve `DERMI_CLASSES` ortam değişkenleri.

## Nasıl çalışır / sınırlılıklar

- **Eğitim ve uygulama arasındaki fark:** model, 256×256 yakın plan cilt yamalarıyla eğitildi.
  Servis fotoğrafın **merkez karesini** alıp 224×224'e getirir. Geniş çekilmiş fotoğraflarda sonuçlar
  daha kötü olabilir; kullanıcıya cilde yakın çekim önerilmesi doğru olur.
- **Kalite kontrolü:** veri setinin kendi ölçütleri (ortalama parlaklık, Laplacian varyansı, RMS kontrast)
  ve eşikleri kullanılır (netlik < 7,44, kontrast < 6,44, parlaklık 73–137 dışı). Ölçümler 256×256 kare
  üzerinde hesaplanır; telefon fotoğraflarında bu eşiklerin davranışı ayrıca doğrulanmadı.
- **Isı haritası:** Grad-CAM, en olası sınıf için son evrişim katmanından üretilir. Analiz edilen merkez
  kare dışındaki alan şeffaf bırakılır, böylece fotoğrafın üzerine bindirildiğinde hizalı görünür.
  Hızlandırmak için `POST /predict?heatmap=false`.
- **Gizlilik:** servis fotoğrafı diske yazmaz, yalnızca bellekte işler.
