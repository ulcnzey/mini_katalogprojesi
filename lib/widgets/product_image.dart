import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final String category;
  final double iconSize;

  const ProductImage({
    super.key,
    required this.imageUrl,
    required this.category,
    this.iconSize = 48,
  });

  IconData _fallbackIcon() {
    switch (category) {
      case 'Ses':
        return Icons.headphones_rounded;
      case 'Bilgisayar':
        return Icons.laptop_mac_rounded;
      case 'Tablet':
        return Icons.tablet_mac_rounded;
      case 'Akıllı Ev':
        return Icons.speaker_rounded;
      case 'Aksesuar':
        return Icons.watch_rounded;
      default:
        return Icons.devices_other_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return Center(
        child: Icon(
          _fallbackIcon(),
          size: iconSize,
          color: const Color(0xFF1D1D1F),
        ),
      );
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(
            _fallbackIcon(),
            size: iconSize,
            color: const Color(0xFF1D1D1F),
          ),
        );
      },
    );
  }
}
