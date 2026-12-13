# Mini Katalog Uygulaması

Flutter ile hazırlanmış, çevrimdışı çalışan bir teknoloji kataloğu. Software Persona ve TNC Group mobil uygulama geliştirme eğitimi kapsamında geliştirildi.

Ana sayfada **Ürünleri gör** düğmesi kataloğu açar. Keşfet ekranında 20 ürün arasında arama yapabilir veya bir kategori seçebilirsiniz. Ürünler her sayfada dört kart hâlinde gösterilir. Bir karta dokununca ürünün açıklaması, fiyatı ve teknik özellikleri açılır.

**Sepete ekle** düğmesi Keşfet’e döner. Çanta simgesindeki sayı sepetteki ürün adedidir. Sepetteki eksi düğmesi bir ürünü çıkarır. **Sepeti tamamla** örnek siparişi bitirip sepeti boşaltır.

## Ekran görüntüleri

| Ana sayfa | Keşfet | Ürün detayı |
| --- | --- | --- |
| [<img src="docs/screenshots/0-ana-sayfa.png" alt="Ana sayfa ve Ürünleri gör düğmesi" width="200">](docs/screenshots/0-ana-sayfa.png) | [<img src="docs/screenshots/1-kesfet.png" alt="Arama ve ürün kartları" width="200">](docs/screenshots/1-kesfet.png) | [<img src="docs/screenshots/2-urun-detayi.png" alt="AirPods Pro ürün detayı" width="200">](docs/screenshots/2-urun-detayi.png) |

| Sepete ekleme | Dolu sepet | Tamamlanan sepet |
| --- | --- | --- |
| [<img src="docs/screenshots/3-sepete-urun-ekleme.png" alt="Sepet sayacı" width="200">](docs/screenshots/3-sepete-urun-ekleme.png) | [<img src="docs/screenshots/4-urun-eklenmis-sepet.png" alt="Sepetteki ürün" width="200">](docs/screenshots/4-urun-eklenmis-sepet.png) | [<img src="docs/screenshots/5-onaylanmis-sepet.png" alt="Sipariş sonrası boş sepet" width="200">](docs/screenshots/5-onaylanmis-sepet.png) |

## Android’de çalıştırma

Kullanılan sürümler Flutter **3.50.2** ve Dart **3.14.2**. Android Studio’dan bir emülatör başlatın. Flutter ve Android SDK kurulu bilgisayarda, proje klasöründe şu komutları çalıştırın.

```sh
flutter pub get
flutter run
```

## Kod ve veriler

- `lib/main.dart` ilk ekranı ve `/detay` rotasını tanımlar. Keşfet ekranı seçilen ürünü `Navigator.pushNamed` ile gönderir. Detay ekranı ürünü `ModalRoute.of(context)!.settings.arguments` ile alır.
- `assets/data/products.json` WANTAPI’nin verdiği ürün kayıtlarını içerir. Uygulama fotoğrafları ve banner’ı `assets/images/` klasöründen okur. [Ürün verileri](https://wantapi.com/products.php) · [Gift Store banner’ı](https://wantapi.com/assets/banner.png)
- `flutter test` ile ürün verilerini ve ana sayfadan sepete kadar olan akışı kontrol edebilirsiniz.
