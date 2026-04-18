import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_navbar.dart';
import 'package:dwaya/ui/widgets/ecommerce/product_card.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key});

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['Price', 'Popularity', 'Deals', 'Organic', 'Premium'];

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    ref.watch(textSizeProvider);

    return Scaffold(
      backgroundColor: AppColors.onPrimary,
      appBar: CustomAppBar(
        titleText: 'Boutique',
        centerTitle: true,
        leadingIcon: Icons.chevron_left,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                 color: themeMode.backgroundColor,
              shape: BoxShape.circle,
             
            
            ),
            child: const Icon(Icons.shopping_cart_outlined, color: Colors.black87, size: 22),
          ),
        ],
      ),
      body: Stack(
        children: [
          // ─── MAIN CONTENT ───
          CustomScrollView(
            slivers: [
                // Search Bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.search, color: Colors.grey.shade400, size: 22),
                                const SizedBox(width: 12),
                                Text('Search here', style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: const Icon(Icons.tune, color: Colors.black87, size: 22),
                        ),
                      ],
                    ),
                  ),
                ),

                // Filters / Chips
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 56,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      itemCount: _filters.length,
                      itemBuilder: (context, index) {
                        final isSelected = _selectedFilterIndex == index;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedFilterIndex = index),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : Colors.grey.shade300,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              _filters[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Product Grid
                SliverPadding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 180), // Espace pour Navbar + Cart Pickup
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => const ProductCard(),
                      childCount: 12, // Nombre de produits
                    ),
                  ),
                ),
              ],
            ),

          // ─── FLOATING CART PICKUP ───
          Positioned(
            bottom: 100, // Juste au-dessus de la CustomNavbar
            left: 24,    // Largeur ajustée avec des marges
            right: 24,
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Petite icône d'image à gauche
                  Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Image.asset(
                        'assets/images/pub.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(Icons.medication, size: 20, color: AppColors.primary),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Texte au centre
                  const Text(
                    '2 items',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  // Flèche à droite
                  Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_right, color: Colors.white, size: 20),
                  ),
                ],
              ),
            ),
          ),

          // ─── CUSTOM NAVBAR ───
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              currentIndex: 3,
              onTap: (index) {},
              themeMode: themeMode,
            ),
          ),
        ],
      ),
    );
  }

}

