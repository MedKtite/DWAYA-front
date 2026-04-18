import 'package:dwaya/providers/auth_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_navbar.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        titleText: 'Profile',
        centerTitle: true,
        leadingIcon: Icons.chevron_left,
        
      ),

      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: Color(0xFFD0D0D0),
                    child: Icon(Icons.person, size: 52, color: Colors.white),
                  ),

                  const SizedBox(height: 12),

                  // ── Name & email ──
                  Text('Mohammed Ktite', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black)),
                  const SizedBox(height: 4),
                  Text('ktite.m3@gmail.com', style: tt.bodySmall?.copyWith(color: Colors.grey.shade500)),

                  const SizedBox(height: 24),

                  // ── Stats card ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: themeMode.surfaceColor2,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: themeMode.borderColor.withValues(alpha: 0.15)),
                        boxShadow: [
                          BoxShadow(
                            color: themeMode.shadowColor,
                            blurRadius: 32,
                            offset: const Offset(0, 12),),]
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          _StatItem(
                            icon: Icons.local_fire_department,
                            iconColor: const Color(0xFFFF6B35),
                            label: 'Calories',
                            value: '756cal',
                          ),
                          _VerticalDivider(),
                          _StatItem(
                            icon: Icons.monitor_heart_outlined,
                            iconColor: const Color(0xFFE53935),
                            label: 'Heart rate',
                            value: '---',
                          ),
                          _VerticalDivider(),
                          _StatItem(
                            icon: Icons.timer_outlined,
                            iconColor: const Color(0xFF43A047),
                            label: 'Weight',
                            value: '103lbs',
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Menu items ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        _MenuItem(
                          icon: Icons.person_search_outlined,
                          title: 'Personal information',
                          subtitle: 'Manage your account information',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.receipt_long_outlined,
                          title: 'Payment history',
                          subtitle: 'View your past orders',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.star_outline_rounded,
                          title: 'Favorites',
                          subtitle: 'View your favorites doctors, pharmacies, and saved products',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.language_outlined,
                          title: 'Language',
                          subtitle: 'Français (FR)',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.lock_outline_rounded,
                          title: 'Privacy Policy',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.settings_outlined,
                          title: 'Paramètres',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.notifications_none_outlined,
                          title: 'Notifications',
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        _MenuItem(
                          icon: Icons.logout_outlined,
                          title: 'Déconnexion',
                          onTap: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                title: const Text('Déconnexion', style: TextStyle(fontWeight: FontWeight.bold)),
                                content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('Annuler'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    child: const Text('Déconnecter'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              ref.read(authProvider.notifier).logout();
                            }
                          },
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Bottom Nav ──
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              currentIndex: 4,
              onTap: (_) {},
              themeMode: themeMode,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helpers ──────────────────────────────────────────────────────────────────

class _StatItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  const _StatItem({required this.icon, required this.iconColor, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 48, color: Colors.grey.shade200);
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.title, this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: themeMode.surfaceColor2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: themeMode.borderColor.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(
              color: themeMode.shadowColor,
              blurRadius: 20,
              offset: const Offset(0, 8),
            )]
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: TextStyle(fontSize: 11, color: Colors.grey.shade500), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }
}
