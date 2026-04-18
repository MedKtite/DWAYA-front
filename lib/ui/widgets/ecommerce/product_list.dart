import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/ecommerce/product_card.dart';
import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  final AppThemeMode themeMode;
  final TextTheme tt;

  const ProductList({super.key, required this.themeMode, required this.tt});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: 4,
        itemBuilder: (context, index) => Container(
          width: 140,
          margin: const EdgeInsets.only(right: 16, bottom: 8, top: 4, left: 4),
          child: const ProductCard(),
        ),
      ),
    );
  }
}
