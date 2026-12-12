import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

class ProductRepository {
  static const String bannerUrl = 'https://wantapi.com/assets/banner.png';
  static const String productsApiUrl = 'https://wantapi.com/products.php';

  static const List<Map<String, dynamic>> _fallbackJson = [
    {
      'id': 1,
      'name': 'AirPods Pro (2. Nesil)',
      'tagline': 'Adaptif ses. Kusursuz netlik.',
      'category': 'Ses',
      'price': 8499,
      'stock': 14,
      'rating': 4.9,
      'description':
          'Gelişmiş Aktif Gürültü Engelleme, Şeffaf Mod ve Kişiselleştirilmiş Uzamsal Ses deneyimiyle her ortamda stüdyo kalitesinde ses sunar.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/MQD83?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'ÇİP': 'H2 Ses Çipi', 'PİL ÖMRÜ': '30 Saat', 'DAYANIKLILIK': 'IP54'},
    },
    {
      'id': 2,
      'name': 'AirPods Max',
      'tagline': 'Yüksek çözünürlüklü ses.',
      'category': 'Ses',
      'price': 21999,
      'stock': 7,
      'rating': 4.8,
      'description':
          'Özel tasarım akustik sürücüler, nefes alabilen örgü taç ve hafızalı köpük kulak yastıkları ile konforu ve yüksek kaliteli sesi bir araya getirir.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/airpods-max-select-skyblue-202011?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'MİMARİ': 'Kulak Üstü', 'PİL ÖMRÜ': '20 Saat ANC', 'BAĞLANTI': 'USB-C'},
    },
    {
      'id': 3,
      'name': 'HomePod Mini',
      'tagline': 'Kompakt boyut. Güçlü bas.',
      'category': 'Akıllı Ev',
      'price': 4299,
      'stock': 18,
      'rating': 4.7,
      'description':
          'Yalnızca 8.4 cm yüksekliğinde olmasına rağmen 360 derece zengin ses alanı sunan akıllı hoparlör.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/homepod-mini-select-orange-202110?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'BOYUT': '8.4 cm', 'SES': '360° Akustik', 'RENK': '5 Seçenek'},
    },
    {
      'id': 4,
      'name': 'MacBook Pro 14"',
      'tagline': 'Sınırları zorlayan performans.',
      'category': 'Bilgisayar',
      'price': 74999,
      'stock': 5,
      'rating': 5.0,
      'description':
          'Liquid Retina XDR ekranı, yeni nesil işlemci mimarisi ve tüm gün süren pil ömrüyle profesyonel iş akışları için geliştirildi.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/mbp14-spaceblack-select-202310?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'EKRAN': '14.2" XDR', 'BELLEK': '16 GB', 'PİL ÖMRÜ': '18 Saat'},
    },
    {
      'id': 5,
      'name': 'iPad Air',
      'tagline': 'İnce. Hafif. Güçlü.',
      'category': 'Tablet',
      'price': 25999,
      'stock': 11,
      'rating': 4.8,
      'description':
          'Göz alıcı Liquid Retina ekranı, yatay stereo hoparlörleri ve kalem desteğiyle yaratıcılığınızı her yere taşıyın.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/ipad-air-finish-select-gallery-202405-11inch-blue?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'EKRAN': '11" Retina', 'AĞIRLIK': '462 gr', 'BAĞLANTI': 'Wi-Fi 6E'},
    },
    {
      'id': 6,
      'name': 'Watch Series 10',
      'tagline': 'Daha ince. Daha akıllı.',
      'category': 'Aksesuar',
      'price': 18499,
      'stock': 16,
      'rating': 4.9,
      'description':
          'Geniş açılı OLED ekranı, gelişmiş sağlık sensörleri ve hızlı şarj özelliğiyle günün her anında yanınızda.',
      'imageUrl':
          'https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/watch-card-40-s10-202409?wid=800&hei=800&fmt=jpeg&qlt=90',
      'specs': {'KASA': '42 mm', 'SU GEÇİRMEZ': '50 Metre', 'ŞARJ': '30 dk %80'},
    },
  ];

  Future<List<Product>> fetchProducts() async {
    try {
      final String rawJson = await rootBundle.loadString('assets/products.json');
      final List<dynamic> decoded = json.decode(rawJson) as List<dynamic>;
      return decoded
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return _fallbackJson.map((item) => Product.fromJson(item)).toList();
    }
  }
}
