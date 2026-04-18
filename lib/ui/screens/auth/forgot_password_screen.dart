import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      setState(() => _isLoading = true);
      
      // Simuler l'envoi d'un email
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _isLoading = false);
          // Naviguer vers l'écran de réinitialisation ou afficher un succès
          context.push('/reset-password');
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
                                Center(
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.lock_reset_rounded,
                                      size: 40,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Mot de passe oublié ?',
                                  textAlign: TextAlign.center,
                                  style: tt.headlineMedium?.copyWith(color: themeMode.primaryTextColor, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Ne vous inquiétez pas, cela arrive. Entrez l'adresse e-mail associée à votre compte.",
                                  style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 24),
                                
                                Text('Email', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Entrer votre email',
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) => value != null && value.contains('@')
                                      ? null
                                      : 'Entrez un email valide',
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
                                            'Envoyer le lien',
                                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                          ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                
                                Center(
                                  child: TextButton(
                                    onPressed: () => context.go('/login'),
                                    child: Text(
                                      'Retour à la connexion',
                                      style: TextStyle(
                                        color: themeMode.primaryTextColor, 
                                        fontWeight: FontWeight.bold,
                                      ),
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