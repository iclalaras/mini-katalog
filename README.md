# Mini Katalog Uygulaması

Software Persona ve TNC Group’un mobil uygulama geliştirme eğitimi için Flutter ile hazırladığım bir ürün kataloğu.

Ana sayfadan **Ürünleri gör** düğmesiyle kataloğa geçiliyor. Keşfet ekranında ürünleri isme veya kategoriye göre arayabilir, bir ürüne dokunup özelliklerini inceleyebilir ve sepete ekleyebilirsiniz. Sepet örnek amaçlıdır, gerçek sipariş oluşturmaz.

[WANTAPI ürün verileri](https://wantapi.com/products.php), ürün fotoğrafları ve [Gift Store görseli](https://wantapi.com/assets/banner.png) uygulamanın içinde yer alıyor. Bu sayede 20 ürünü internet bağlantısı olmadan da görebilirsiniz.

## Çalıştırma

Flutter 3.50.2 ve Dart 3.14.2 kullandım.

Android emülatörünü açın. Proje klasöründe sırasıyla şu komutları çalıştırın.

```sh
flutter pub get
flutter run
```

## Ekran görüntüleri

| Ana sayfa | Keşfet | Ürün detayı |
| --- | --- | --- |
| ![Ana sayfa](docs/screenshots/0-ana-sayfa.png) | ![Keşfet](docs/screenshots/1-kesfet.png) | ![Ürün detayı](docs/screenshots/2-urun-detayi.png) |

| Sepete ekleme | Sepet | Sipariş sonrası |
| --- | --- | --- |
| ![Sepet sayacı](docs/screenshots/3-sepete-urun-ekleme.png) | ![Dolu sepet](docs/screenshots/4-urun-eklenmis-sepet.png) | ![Boş sepet](docs/screenshots/5-onaylanmis-sepet.png) |
