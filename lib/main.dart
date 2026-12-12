import 'package:flutter/material.dart';
import 'data/product_repository.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final ProductRepository _repository = ProductRepository();
  List<Product> _products = [];
  final List<CartItem> _cartItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final List<Product> items = await _repository.fetchProducts();
    if (!mounted) return;
    setState(() {
      _products = items;
      _isLoading = false;
    });
  }

  int get _totalCartCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  void _addToCart(Product product) {
    setState(() {
      final int existingIndex =
          _cartItems.indexWhere((item) => item.product.id == product.id);
      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity++;
      } else {
        _cartItems.add(CartItem(product: product));
      }
    });
  }

  void _removeFromCart(int productId) {
    setState(() {
      final int existingIndex =
          _cartItems.indexWhere((item) => item.product.id == productId);
      if (existingIndex >= 0) {
        if (_cartItems[existingIndex].quantity > 1) {
          _cartItems[existingIndex].quantity--;
        } else {
          _cartItems.removeAt(existingIndex);
        }
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog Uygulaması',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1D1D1F),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => _isLoading
            ? const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              )
            : HomeScreen(
                products: _products,
                cartCount: _totalCartCount,
              ),
        ProductDetailScreen.routeName: (context) => ProductDetailScreen(
              onAddToCart: _addToCart,
              cartCount: _totalCartCount,
            ),
        CartScreen.routeName: (context) => CartScreen(
              cartItems: _cartItems,
              onRemoveItem: _removeFromCart,
              onCheckout: _clearCart,
            ),
      },
    );
  }
}
