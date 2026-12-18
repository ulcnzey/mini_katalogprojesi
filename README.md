# Mini Katalog Uygulaması

Flutter Temel Eğitim Haftası kapsamında geliştirilmiş, yalnızca yerleşik `material.dart` kütüphanesini kullanan minimalist ve modern **Mini Katalog Uygulaması**.

## Proje Özeti
- **Keşfet / Katalog Ekranı (`HomeScreen`)**: Minimalist başlık, anlık arama çubuğu, demo banner görseli, kategori filtreleri ve `GridView` ile 2 sütunlu ürün kartları.
- **Ürün Detay Ekranı (`ProductDetailScreen`)**: `Hero` geçiş animasyonu, `Navigator.pushNamed` + `Route Arguments` ile taşınan ürün verisi, teknik özellik kartları ve sabit `"Sepete Ekle"` alt çubuğu.
- **Sepet Ekranı (`CartScreen`)**: Ürün adet kontrolü, ürün çıkarma, boş sepet görünümü ve sipariş tamamlama simülasyonu.
- **Veri Modeli (`Product`)**: `fromJson` / `toJson` metotlarıyla JSON simülasyonu (`assets/products.json`).

## Kullanılan Flutter Sürümü
- Flutter SDK: `3.47.9 (channel stable) · Dart 3.13.7`
- Paketler: Yalnızca `flutter/material.dart` (ekstra paket kullanılmamıştır).

## Klasör Yapısı
```text
lib/
 ├── main.dart
 ├── data/
 │    └── product_repository.dart
 ├── models/
 │    └── product.dart
 ├── screens/
 │    ├── home_screen.dart
 │    ├── product_detail_screen.dart
 │    └── cart_screen.dart
 └── widgets/
      ├── product_card.dart
      └── product_image.dart
assets/
 └── products.json
```

## Çalıştırma Adımları
```bash
flutter create .
flutter pub get
flutter run
```

## Ekran Görüntüleri
> Uygulamayı çalıştırdıktan sonra aldığınız ekran görüntülerini `screenshots/` klasörüne ekleyip aşağıya bağlayabilirsiniz.

<<<<<<< HEAD
- Keşfet / Katalog Ekranı: `screenshots/discover.png`
- Ürün Detay Ekranı: `screenshots/detail.png`
- Sepet Ekranı (Dolu / Boş): `screenshots/cart.png`
=======
- Keşfet / Katalog Ekranı:
<img width="384" height="859" alt="image" src="https://github.com/user-attachments/assets/61680395-5723-4cee-b507-b1f8da068342" />

- Ürün Detay Ekranı:
  <img width="390" height="856" alt="image" src="https://github.com/user-attachments/assets/e40c068a-8dec-46ec-ae7c-c73baadd3e9b" />

- Sepet Ekranı (Dolu / Boş):
  <img width="376" height="844" alt="image" src="https://github.com/user-attachments/assets/9d1f762a-92c6-4989-bc07-77817e5c80ba" />
>>>>>>> 883e9fd7a8c1640e491dd0a010caa9d65f418d52

