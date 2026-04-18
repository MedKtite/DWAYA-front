import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_text_field.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../../../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      setState(() => _isLoading = true);
      try {
        await ref.read(authProvider.notifier).login(
              _emailController.text.trim(),
              _passwordController.text.trim(),
            );
      } catch (e) {
        if (mounted) showGlobalErrorMessage(e.toString().replaceAll('Exception: ', ''));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;
    final tt = CustomTextTheme.build(themeMode.isDark, textScale);

    return Scaffold(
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
                        LiquidGlass.withOwnLayer(
                          settings: LiquidGlassSettings(
                            thickness: 22,
                            blur: 18,
                            glassColor: themeMode.isDark
                                ? const Color(0x1AFFFFFF)
                                : const Color(0x55FFFFFF),
                          ),
                          shape: LiquidRoundedSuperellipse(borderRadius: 24),
                          child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Bienvenue !', style: tt.headlineLarge,),
                                const SizedBox(height: 8),
                                Text(
                                  'Connectez-vous pour continuer',
                                  style: tt.bodyMedium?.copyWith(color: themeMode.secondaryTextColor),
                                ),
                                const SizedBox(height: 20),
                                Text('Email', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Entrer votre email',
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) => value != null && value.contains('@')
                                      ? null
                                      : 'Enter a valid email',
                                ),
                                const SizedBox(height: 20),
                                Text('Mot de passe', style: tt.bodyMedium?.copyWith(color: themeMode.headerTitleColor, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                CustomTextField(
                                  hintText: 'Entrer votre mot de passe',
                                  controller: _passwordController,
                                  keyboardType: TextInputType.text,
                                  obscureText: true,
                                  validator: (value) => value != null && value.length >= 6
                                      ? null
                                      : 'Password must be at least 6 characters',
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: Checkbox(
                                            value: _rememberMe,
                                            activeColor: themeMode.primaryTextColor,
                                            side: BorderSide(color: themeMode.borderColor, width: 2),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            onChanged: (val) {
                                              setState(() => _rememberMe = val ?? false);
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Remember me',
                                          style: tt.labelLarge?.copyWith(color: themeMode.secondaryTextColor),
                                        ),
                                      ],
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: Text(
                                        'Forgot password?',
                                        style: tt.labelLarge?.copyWith(color: themeMode.primaryTextColor),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 32),
                                SizedBox(
                                  width: double.infinity,
                                  height: 43,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    
                                    backgroundColor: themeMode.buttonColorBackground,
                                    foregroundColor: themeMode.buttonColorForeground,),
                                    onPressed: _isLoading ? null : _submitLogin,
                                    child: const Text(
                                      'Se connecter',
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
                                //   text: 'Continue with Apple',
                                //   svgAsset: 'assets/images/apple_logo.svg',
                                //   onPressed: () {},
                                //   themeMode: themeMode,
                                // ),
                             
                                // const SizedBox(height: 12),
                                   _SocialButton(
                                  text: 'Continue with Google',
                                  svgAsset: 'assets/images/google_logo.svg',
                                  onPressed: () {},
                                  themeMode: themeMode,
                                ),
                               
                                const SizedBox(height: 24),
                                Center(
                                  child: GestureDetector(
                                    onTap: () => context.push('/register'),
                                    child: RichText(
                                      text: TextSpan(
                                        text: "Vous n'avez pas de compte ? ",
                                        style: tt.bodySmall?.copyWith(color: themeMode.secondaryTextColor),
                                        children: [
                                          TextSpan(
                                          text: 'Inscrivez-vous',
                                          style: TextStyle(color: themeMode.primaryTextColor, fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => context.push('/register'),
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
