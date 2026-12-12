# Mini Katalog Uygulaması

Mini Katalog, 20 teknoloji ürününü çevrimdışı keşfedebileceğiniz bir Flutter uygulamasıdır. Katalogda ürün arayabilir, kategoriye göre filtreleyebilir, teknik özellikleri inceleyebilir ve örnek bir alışveriş sepeti oluşturabilirsiniz.

## Uygulamadan ekranlar

### Ürün keşfetme

Keşfet ekranı ürünleri dörderli sayfalar hâlinde gösterir. Arama ve kategori filtresi tüm katalogda çalışır. Bir karta dokunduğunuzda ürünün fotoğrafı, açıklaması, teknik özellikleri ve fiyatı açılır.

| Keşfet | Ürün detayı |
| --- | --- |
| [<img src="docs/screenshots/1-kesfet.png" alt="Keşfet ekranında arama alanı, Gift Store banner’ı ve dört ürün kartı" width="240">](docs/screenshots/1-kesfet.png) | [<img src="docs/screenshots/2-urun-detayi.png" alt="AirPods Pro ürününün açıklaması, teknik özellikleri, fiyatı ve Sepete ekle düğmesi" width="240">](docs/screenshots/2-urun-detayi.png) |

### Sepet

**Sepete ekle** düğmesi sizi Keşfet ekranına döndürür ve sağ üstteki çanta simgesinde ürün adedini gösterir. Çantaya dokunarak sepeti açabilir, eksi düğmesiyle bir ürünü çıkarabilirsiniz. **Sepeti tamamla** örnek siparişi tamamlayıp sepeti boşaltır.

| Ürün eklendiğinde | Sepetteki ürün | Sipariş tamamlandığında |
| --- | --- | --- |
| [<img src="docs/screenshots/3-sepete_urun_ekleme.png" alt="Ürün eklendikten sonra Keşfet ekranında 1 gösteren çanta simgesi" width="220">](docs/screenshots/3-sepete_urun_ekleme.png) | [<img src="docs/screenshots/4-urun_eklenmis_sepet.png" alt="Sepette AirPods Pro, fiyatı ve ürünü çıkarma düğmesi" width="220">](docs/screenshots/4-urun_eklenmis_sepet.png) | [<img src="docs/screenshots/5-onaylanmis_sepet.png" alt="Sipariş simülasyonu tamamlandı mesajı ve boş sepet" width="220">](docs/screenshots/5-onaylanmis_sepet.png) |

## Android’de çalıştırma

Proje **Flutter 3.50.2** ve **Dart 3.14.2** ile geliştirildi ve Pixel 7 Android emülatöründe test edildi.

1. Flutter SDK ve Android SDK kurulu bir bilgisayarda proje klasörünü açın.
2. Android Studio’da **Device Manager** üzerinden bir emülatör başlatın veya USB hata ayıklaması açık bir Android cihaz bağlayın.
3. Proje klasöründe aşağıdaki komutları çalıştırın.

```sh
flutter pub get
flutter run
```

Birden fazla cihaz bağlıysa `flutter devices` ile cihaz kimliklerini listeleyip `flutter run -d CIHAZ_KIMLIGI` ile hedefi seçebilirsiniz.

## Proje yapısı ve testler

[Ürün modeli](lib/models/product.dart) yerel JSON kayıtlarını Dart nesnelerine dönüştürür. [Keşfet, ürün detayı ve sepet ekranları](lib/screens/) Flutter’ın Material bileşenleriyle oluşturulmuştur. Bir ürün kartına dokunulduğunda `Navigator.pushNamed`, seçilen ürünü `arguments: product` ile `/detay` rotasına gönderir. Ürün detayı ekranı bu veriyi `ModalRoute.of(context)!.settings.arguments` üzerinden okur. Sepet oturum boyunca bellekte tutulur ve ürün adedi `setState` ile güncellenir.

`flutter analyze` ile kodu denetleyebilir, `flutter test` ile ürün verilerini, yerel görselleri, sayfalamayı, filtrelemeyi ve sepet akışını sınayabilirsiniz.

## Proje hakkında

Mini Katalog, Software Persona ve TNC Group’un mobil uygulama geliştirme eğitimi kapsamında geliştirildi. Ürün kayıtları, fotoğraflar ve Gift Store banner’ı WANTAPI’nin eğitim verilerinden alınmıştır ve uygulamayla birlikte gelir. [Ürün verileri](https://wantapi.com/products.php) · [Gift Store banner’ı](https://wantapi.com/assets/banner.png)
