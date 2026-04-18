import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_navbar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/ui/widgets/appointment/doctor_card.dart';
import 'package:dwaya/ui/widgets/ecommerce/product_list.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeaderSection(themeMode: themeMode, tt: tt),
                
                // Que cherchez vous ?
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    'Que cherchez vous ?',
                    style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),
                const SizedBox(height: 16),
                _CategoriesSection(themeMode: themeMode, tt: tt),
                const SizedBox(height: 32),

                // Product on Sale
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Produits en Promotion',
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                      Text(
                        'Plus',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: themeMode.primaryTextColor, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ProductList(themeMode: themeMode, tt: tt),
                const SizedBox(height: 32),

                // Doctors
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Doctors',
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                      Text(
                        'Plus',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: themeMode.primaryTextColor, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _DoctorsSection(themeMode: themeMode, tt: tt),
                const SizedBox(height: 100),
              ],
            ),
          ),
          
          // Barre de navigation flottante
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (index) => setState(() => _currentNavIndex = index),
              themeMode: themeMode,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── HEADER ET BANNIERE ──────────────────────────────────────────────────────

class _HeaderSection extends StatefulWidget {
  final AppThemeMode themeMode;
  final TextTheme tt;

  const _HeaderSection({required this.themeMode, required this.tt});

  @override
  State<_HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<_HeaderSection> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Fond teal courbé ────────────────────────────────────────
        Container(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 20,
            left: 24,
            right: 24,
            bottom: 64,
          ),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            image: DecorationImage(
              image: AssetImage('assets/images/header_background.png'),
              fit: BoxFit.cover
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hi, Ktite',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Welcome back!',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildIconButton(Icons.chat_bubble_outline, '3'),
                      const SizedBox(width: 12),
                      _buildIconButton(Icons.notifications_none_outlined, null),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      hintText: 'Rechercher ici...',
                      
                      controller: _searchController,
                      keyboardType: TextInputType.text,
                      color: Colors.white,
                      borderColor: Colors.transparent,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    height: 43,
                    width: 43,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tune, color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
        ),

        // ── Bannière (flux normal, légère superposition via translate) ──
        Transform.translate(
          offset: const Offset(0, -32),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Container(
                height: 160,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.white,
                      Color(0xFFD6E8FF),
                    ],
                    stops: [0.45, 1.0],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Find Your Perfect Health Match',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: widget.themeMode.secondaryTextColor,
                              ),
                            ),
                            const SizedBox(height: 6),
                             Text(
                              'Connect with top spécialistes',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: widget.themeMode.secondaryTextColor),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                                minimumSize: const Size(0, 32),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              child: const Text('Voir Plus', style: TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(
                          'assets/images/pub.png',
                          fit: BoxFit.cover,
                          height: 140,
                          alignment: Alignment.bottomCenter,
                          errorBuilder: (_, __, ___) => const Icon(Icons.medical_services, size: 60, color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, String? badge) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.black87, size: 20),
        ),
        if (badge != null)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge,
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }
}


class _CategoriesSection extends StatelessWidget {
  final AppThemeMode themeMode;
  final TextTheme tt;

  const _CategoriesSection({required this.themeMode, required this.tt});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildCategoryItem(context, Icons.medical_information_outlined, 'Médecins', () {
            context.push('/doctors');
          }),
          _buildCategoryItem(context, Icons.medication_outlined, 'Pharmacies', () {
            context.push('/pharmacies');
          }),
          _buildCategoryItem(context, Icons.add_box_rounded, 'Médicaments', () {
            context.push('/medications');
          }),
          _buildCategoryItem(context, Icons.help_outline_rounded, 'Questions', () {
            context.push('/questions');
          }),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, IconData icon, String label, [VoidCallback? onTap]) {
    return GestureDetector(
      onTap: () {
        onTap?.call();
      },
      child: Column(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: themeMode.primaryTextColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── DOCTORS ─────────────────────────────────────────────────────────────────

class _DoctorsSection extends StatelessWidget {
  final AppThemeMode themeMode;
  final TextTheme tt;

  const _DoctorsSection({required this.themeMode, required this.tt});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        children: [
          DoctorCardCompact(
            name: 'Dr. Amine Abdeloudoud',
            specialty: 'Dentiste',
            timeStatus: 'Ouvre à 9h00',
            imageUrl: 'assets/images/pub.png',
            themeMode: themeMode,
            onBook: () {},
          ),
          const SizedBox(width: 12),
          DoctorCardCompact(
            name: 'Dr. Sara Mansouri',
            specialty: 'Cardiologue',
            timeStatus: 'Ouvre à 10h00',
            imageUrl: 'assets/images/pub.png',
            themeMode: themeMode,
            onBook: () {},
          ),
          const SizedBox(width: 12),
          DoctorCardCompact(
            name: 'Dr. Karim Benali',
            specialty: 'Pédiatre',
            timeStatus: 'Ouvre à 8h30',
            imageUrl: 'assets/images/pub.png',
            themeMode: themeMode,
            onBook: () {},
          ),
        ],
      ),
    );
  }
}

