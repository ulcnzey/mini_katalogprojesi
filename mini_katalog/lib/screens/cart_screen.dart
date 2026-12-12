import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_image.dart';

class CartScreen extends StatelessWidget {
  static const String routeName = '/cart';

  final List<CartItem> cartItems;
  final void Function(int productId) onRemoveItem;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onRemoveItem,
    required this.onCheckout,
  });

  String _formatPrice(double price) {
    final String raw = price.toStringAsFixed(0);
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      final int reverseIndex = raw.length - i;
      buffer.write(raw[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write('.');
      }
    }
    return '₺$buffer';
  }

  @override
  Widget build(BuildContext context) {
    final double total = cartItems.fold(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leadingWidth: 96,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 16,
            color: Color(0xFF1D1D1F),
          ),
          label: const Text(
            'Sepet',
            style: TextStyle(
              color: Color(0xFF1D1D1F),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: cartItems.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 64,
                          color: Color(0xFFC7C7CC),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Sepetiniz şu an boş',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6E6E73),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Alışverişe başlamak için katalogdan ürün ekleyin.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF86868B),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: cartItems.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 24,
                      color: Color(0xFFF0F0F5),
                    ),
                    itemBuilder: (context, index) {
                      final CartItem item = cartItems[index];
                      return Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ProductImage(
                              imageUrl: item.product.imageUrl,
                              category: item.product.category,
                              iconSize: 28,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.product.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1D1D1F),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.product.tagline,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF86868B),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${item.quantity} adet · ${_formatPrice(item.totalPrice)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1D1D1F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => onRemoveItem(item.product.id),
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: Color(0xFF86868B),
                            ),
                            tooltip: 'Ürünü Çıkar',
                          ),
                        ],
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: Color(0xFF6E6E73),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          cartItems.isEmpty
                              ? 'Tüm siparişlerde ücretsiz kargo fırsatı.'
                              : 'Toplam Tutar: ${_formatPrice(total)} (Ücretsiz Kargo)',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF424245),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF1D1D1F),
                      disabledBackgroundColor: const Color(0xFFD1D1D6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: cartItems.isEmpty
                        ? null
                        : () {
                            onCheckout();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Siparişiniz alındı! (Demo simülasyon)',
                                ),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            Navigator.pop(context);
                          },
                    child: const Text(
                      'Siparişi Tamamla',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
