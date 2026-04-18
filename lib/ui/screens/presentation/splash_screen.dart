
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/frontend/preferences_service.dart';
import '../../../utils/themes/themes.dart';
import '../../../utils/snackbar_utils.dart';

class Splash extends ConsumerStatefulWidget {
  const Splash({super.key});

  @override
  ConsumerState<Splash> createState() => _SplashState();
}

class _SplashState extends ConsumerState<Splash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Hide system navigation bar for this screen only
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _controller = AnimationController(vsync: this);

    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 3), () async {
      if (mounted) {
        ref.read(authProvider);

        final isFirstLaunch = await PreferencesService().isFirstLaunch();
        if (!mounted) return;

        if (isFirstLaunch) {
          context.go('/onboarding');
        } else {
          context.go('/login');
        }
      }
    });
  }

  @override
  void dispose() {
    // Restore system navigation bar when leaving this screen
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: GestureDetector(
          onLongPress: () async {
            await PreferencesService().clearFirstInstall();
            if (!mounted) return;
            showGlobalInfoMessage('Onboarding reset for testing');

            if (context.mounted) {
              context.go('/onboarding');
            }
          },
          child: Center(
            child: Lottie.asset(
              'assets/animations/dwaya_splash.json',
              width: 320,
              controller: _controller,
              repeat: false,
              animate: false,
              onLoaded: (composition) {
                const double speed = 1.3;
                _controller
                  ..duration = Duration(
                    milliseconds:
                        (composition.duration.inMilliseconds / speed).round(),
                  )
                  ..forward();
              },
            ),
          ),
        ),
      ),
    );
  }
}
