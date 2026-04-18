import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      setState(() => _isLoading = true);
      
      // Simuler l'appel API
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _isLoading = false);
          // Retourner à l'écran de connexion après succès
          context.go('/login');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        onLeadingPressed: () => context.pop(),
      ),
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
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Nouveau mot de passe',
                                  style: tt.headlineMedium,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Veuillez créer un nouveau mot de passe sécurisé.",
                                  style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 24),
                                
                                Text('Nouveau mot de passe', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Nouveau mot de passe',
                                  controller: _passwordController,
                                  keyboardType: TextInputType.text,
                                  obscureText: true,
                                  validator: (value) => value != null && value.length >= 6
                                      ? null
                                      : 'Au moins 6 caractères requis',
                                ),
                                const SizedBox(height: 16),

                                Text('Confirmer le mot de passe', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Confirmer le mot de passe',
                                  controller: _confirmPasswordController,
                                  keyboardType: TextInputType.text,
                                  obscureText: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Veuillez confirmer le mot de passe';
                                    }
                                    if (value != _passwordController.text) {
                                      return 'Les mots de passe ne correspondent pas';
                                    }
                                    return null;
                                  },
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
                                    ),
                                    onPressed: _isLoading ? null : _submit,
                                    child: _isLoading 
                                        ? const SizedBox(
                                            width: 20, height: 20,
                                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                          )
                                        : const Text(
                                            'Mettre à jour',
                                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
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
}