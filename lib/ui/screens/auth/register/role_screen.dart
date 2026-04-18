import 'package:dwaya/providers/auth_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/status_bottom_sheet.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RoleScreen extends ConsumerStatefulWidget {
  final Map<String, String> basicInfo;
  const RoleScreen({super.key, required this.basicInfo});

  @override
  ConsumerState<RoleScreen> createState() => _RoleScreenState();
}

class _RoleScreenState extends ConsumerState<RoleScreen> {
  int? _selectedRoleIndex;
  bool _isLoading = false;

  Future<void> _submitRole() async {
    if (_selectedRoleIndex == null) return;

    const roles = ['PATIENT', 'PHARMACIST', 'DOCTOR'];
    final role = roles[_selectedRoleIndex!];
    final info = widget.basicInfo;

    setState(() => _isLoading = true);
    try {
      await ref.read(authProvider.notifier).register(
            info['firstName']!,
            info['lastName']!,
            info['email']!,
            info['phone']!,
            info['password']!,
            role,
          );
      if (!mounted) return;
      await showStatusBottomSheet(
        context: context,
        icon: Icons.mark_email_unread_outlined,
        title: 'Email envoyé !',
        subtitle: 'Cliquez sur le lien dans votre boîte mail pour activer votre compte.',
        buttonText: 'Aller à la connexion',
        onButtonPressed: () => context.go('/login'),
      );
    } catch (e) {
      if (mounted) showGlobalErrorMessage(e.toString().replaceAll('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      appBar: CustomAppBar(
        titleText: 'Création de compte',
        centerTitle: true,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        onLeadingPressed: () => context.go('/register'),
      ),
      extendBodyBehindAppBar: true,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: themeMode.cardColor,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: themeMode.borderColor.withValues(alpha: 0.15),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: themeMode.shadowColor,
                                blurRadius: 32,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  _buildStepIndicator(isActive: true),
                                  const SizedBox(width: 4),
                                  _buildStepIndicator(isActive: true),
                                  const SizedBox(width: 4),
                                  _buildStepIndicator(isActive: false, color: themeMode.dividerColor),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Text('Choisissez votre rôle', style: tt.headlineMedium),
                              const SizedBox(height: 8),
                              Text(
                                'Rejoignez notre communauté qui apporte des solutions à tous',
                                style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                              ),
                              const SizedBox(height: 32),
                              _RoleCard(
                                tag: 'ACCÈS SANTÉ',
                                title: 'Patient',
                                description: 'Commandez des médicaments et gérez vos dossiers médicaux',
                                icon: Icons.person,
                                isSelected: _selectedRoleIndex == 0,
                                onTap: () => setState(() => _selectedRoleIndex = 0),
                                themeMode: themeMode,
                                textTheme: tt,
                              ),
                              const SizedBox(height: 16),
                              _RoleCard(
                                tag: 'PARTENAIRE',
                                title: 'Pharmacien',
                                description: 'Gérez les stocks et préparez les ordonnances',
                                icon: Icons.storefront_rounded,
                                isSelected: _selectedRoleIndex == 1,
                                onTap: () => setState(() => _selectedRoleIndex = 1),
                                themeMode: themeMode,
                                textTheme: tt,
                              ),
                              const SizedBox(height: 16),
                              _RoleCard(
                                tag: 'PROFESSIONNEL',
                                title: 'Médecin',
                                description: 'Proposez des consultations et gérez les ordonnances numériques',
                                icon: Icons.medical_services_outlined,
                                isSelected: _selectedRoleIndex == 2,
                                onTap: () => setState(() => _selectedRoleIndex = 2),
                                themeMode: themeMode,
                                textTheme: tt,
                              ),
                              const SizedBox(height: 32),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    backgroundColor: themeMode.buttonColorBackground,
                                    foregroundColor: themeMode.buttonColorForeground,
                                    disabledBackgroundColor: themeMode.buttonColorBackground.withValues(alpha: 0.5),
                                  ),
                                  onPressed: (_selectedRoleIndex != null && !_isLoading) ? _submitRole : null,
                                  child: _isLoading
                                      ? SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: themeMode.buttonColorForeground,
                                          ),
                                        )
                                      : const Text(
                                    "Continuer",
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator({required bool isActive, Color? color}) {
    return Container(
      width: 24,
      height: 4,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String tag;
  final String title;
  final String description;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final AppThemeMode themeMode;
  final TextTheme textTheme;

  const _RoleCard({
    required this.tag,
    required this.title,
    required this.description,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.themeMode,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isSelected 
        ? AppColors.primary.withValues(alpha: 0.08) 
        : themeMode.surfaceColor2;
    final borderColor = isSelected 
        ? AppColors.primary 
        : AppColors.primary.withValues(alpha: 0.3);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1 ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tag,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(
                      color: themeMode.headerTitleColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeMode.secondaryTextColor,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Icon(
              icon,
              color: isSelected ? AppColors.primary : themeMode.secondaryTextColor,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}