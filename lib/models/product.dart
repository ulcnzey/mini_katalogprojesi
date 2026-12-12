class Product {
  final int id;
  final String name;
  final String tagline;
  final String category;
  final double price;
  final int stock;
  final double rating;
  final String description;
  final String imageUrl;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.category,
    required this.price,
    required this.stock,
    required this.rating,
    required this.description,
    required this.imageUrl,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> rawSpecs =
        (json['specs'] as Map<String, dynamic>?) ?? {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'İsimsiz Ürün',
      tagline: json['tagline'] as String? ?? '',
      category: json['category'] as String? ?? 'Genel',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      stock: json['stock'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'category': category,
      'price': price,
      'stock': stock,
      'rating': rating,
      'description': description,
      'imageUrl': imageUrl,
      'specs': specs,
    };
  }
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;
}
