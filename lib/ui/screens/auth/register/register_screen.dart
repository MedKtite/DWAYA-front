import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
      appBar: CustomAppBar(
        titleText: '',
        onLeadingPressed: () => context.pop(),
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
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                SizedBox(
                                  width: 120,
                                  child: Row(
                                  children: List.generate(3, (i) {
                                    final isActive = i == 0;
                                    return Expanded(
                                    child: Container(
                                      margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
                                      height: 6,
                                      decoration: BoxDecoration(
                                      color: isActive
                                        ? themeMode.buttonColorBackground
                                        : themeMode.borderColor.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    );
                                  }),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text('Créer un compte', style: tt.headlineMedium),
                                const SizedBox(height: 4),
                                Text(
                                  'Inscrivez-vous pour commencer',
                                style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 20),

                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Prénom', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                          const SizedBox(height: 8),
                                          CustomTextField(
                                            hintText: 'Prénom',
                                            controller: _firstNameController,
                                            keyboardType: TextInputType.name,
                                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Requis' : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Nom', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                          const SizedBox(height: 8),
                                          CustomTextField(
                                            hintText: 'Nom',
                                            controller: _lastNameController,
                                            keyboardType: TextInputType.name,
                                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Requis' : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                Text('Email', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Entrer votre email',
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (v) => (v != null && v.contains('@')) ? null : 'Email invalide',
                                ),
                                const SizedBox(height: 16),

                                Text('Téléphone', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Entrer votre téléphone',
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Requis' : null,
                                ),
                                const SizedBox(height: 16),

                                Text('Mot de passe', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Créer un mot de passe',
                                  controller: _passwordController,
                                  keyboardType: TextInputType.text,
                                  obscureText: _obscurePassword,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                      color: themeMode.secondaryTextColor,
                                      size: 20,
                                    ),
                                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                  ),
                                  validator: (v) => (v != null && v.length >= 6) ? null : 'Minimum 6 caractères',
                                ),
                                const SizedBox(height: 16),

                                Text('Confirmer le mot de passe', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Confirmer votre mot de passe',
                                  controller: _confirmPasswordController,
                                  keyboardType: TextInputType.text,
                                  obscureText: _obscureConfirmPassword,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                      color: themeMode.secondaryTextColor,
                                      size: 20,
                                    ),
                                    onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return 'Requis';
                                    if (v != _passwordController.text) return 'Les mots de passe ne correspondent pas';
                                    return null;
                                  },
                                ),
                                // const SizedBox(height: 16),

                                // Text('Rôle', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                // const SizedBox(height: 8),
                                // DropdownButtonFormField<String>(
                                //   value: _selectedRole,
                                //   decoration: inputDecoration('Sélectionner un rôle', themeMode),
                                //   dropdownColor: themeMode.cardColor,
                                //   style: TextStyle(color: themeMode.primaryTextColor, fontSize: 14),
                                //   items: const [
                                //     DropdownMenuItem(value: 'patient', child: Text('Patient')),
                                //     DropdownMenuItem(value: 'pharmacist', child: Text('Pharmacien')),
                                //     DropdownMenuItem(value: 'doctor', child: Text('Médecin')),
                                //   ],
                                //   onChanged: (v) {
                                //     if (v != null) setState(() => _selectedRole = v);
                                //   },
                                // ),
                                const SizedBox(height: 32),

                                SizedBox(
                                  width: double.infinity,
                                  height: 43,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                      backgroundColor: themeMode.buttonColorBackground,
                                      foregroundColor: themeMode.buttonColorForeground,
                                    ),
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        FocusScope.of(context).unfocus();
                                        context.go('/role', extra: {
                                          'firstName': _firstNameController.text.trim(),
                                          'lastName': _lastNameController.text.trim(),
                                          'email': _emailController.text.trim(),
                                          'phone': _phoneController.text.trim(),
                                          'password': _passwordController.text,
                                        });
                                      }
                                    },
                                    child: const Text(
                                      'Suivant',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),

                                Row(
                                  children: [
                                    Expanded(child: Divider(color: themeMode.dividerColor)),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16),
                                      child: Text('Or', style: tt.bodySmall?.copyWith(color: themeMode.dividerColor)),
                                    ),
                                    Expanded(child: Divider(color: themeMode.dividerColor)),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                //  _SocialButton(
                                //   text: "S'inscrire avec Apple",
                                //   svgAsset: 'assets/images/apple_logo.svg',
                                //   onPressed: () {},
                                //   themeMode: themeMode,
                                // ),

                               
                                // const SizedBox(height: 12),
                                 _SocialButton(
                                  text: "S'inscrire avec Google",
                                  svgAsset: 'assets/images/google_logo.svg',
                                  onPressed: () {},
                                  themeMode: themeMode,
                                ),
                                

                                Center(
                                  child: GestureDetector(
                                    onTap: () => context.pop(),
                                    child: RichText(
                                      text: TextSpan(
                                        text: "Vous avez déjà un compte ? ",
                                        style: tt.bodySmall?.copyWith(color: themeMode.secondaryTextColor),
                                        children: [
                                          TextSpan(
                                            text: 'Connectez-vous',
                                            style: TextStyle(color: themeMode.primaryTextColor, fontWeight: FontWeight.bold),
                                          ),
                                        ],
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

class _SocialButton extends StatelessWidget {
  final String text;
  final String svgAsset;
  final AppThemeMode themeMode;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.text,
    required this.svgAsset,
    required this.themeMode,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: themeMode.cardColor,
          side: BorderSide(color: themeMode.borderColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(svgAsset, width: 22, height: 22),
            const SizedBox(width: 12),
            Text(
              text,
              style: tt.labelLarge?.copyWith(color: themeMode.secondaryTextColor),
            ),
          ],
        ),
      ),
    );
  }
}
