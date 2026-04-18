import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../providers/theme_mode_provider.dart';

// ── Page data ──────────────────────────────────────────────────────────────────

class _PageData {
  final String titleStart;
  final String titleHighlight;
  final String description;

  const _PageData({
    required this.titleStart,
    required this.titleHighlight,
    required this.description,
  });
}

const _pages = [
  _PageData(
    titleStart: 'Trouvez vos médicaments ',
    titleHighlight: 'en secondes',
    description:
        'Diffusez votre ordonnance comme une demande SOS. Les pharmaciens à proximité reçoivent votre alerte instantanément, confirmant le stock sans un seul appel.',
  ),
  _PageData(
    titleStart: 'Ne cherchez plus jamais ',
    titleHighlight: 'dans le noir',
    description:
        'Trouvez instantanément des pharmacies de garde vérifiées à proximité, mises à jour en temps réel à travers le Maroc.',
  ),
  _PageData(
    titleStart: 'Vos essentiels santé, ',
    titleHighlight: 'livrés',
    description:
        'Achetez des produits de parapharmacie en toute sécurité et faites-les livrer à votre porte.',
  ),
];

// ── Per-page card configs ──────────────────────────────────────────────────────
class _CardCfg {
  final String image;
  final double dx, dy, angle, w, h;
  final bool front;

  const _CardCfg({
    required this.image,
    required this.dx,
    required this.dy,
    required this.angle,
    required this.w,
    required this.h,
    this.front = false,
  });
}

const _cardLayouts = [
  // Page 0 — img1 front, img2 back-left, img3 back-right
  [
    _CardCfg(image: 'assets/images/onboarding2.webp', dx: -80, dy: 52, angle: -0.26, w: 200, h: 228),
    _CardCfg(image: 'assets/images/onbording3.webp',  dx:  78, dy: 45, angle:  0.22, w: 198, h: 225),
    _CardCfg(image: 'assets/images/onboarding1.webp', dx:   2, dy: -24, angle:  0.05, w: 235, h: 265, front: true),
  ],
  // Page 1 — img2 front, img3 back-left, img1 back-right
  [
    _CardCfg(image: 'assets/images/onbording3.webp',  dx: -82, dy: 48, angle: -0.20, w: 198, h: 225),
    _CardCfg(image: 'assets/images/onboarding1.webp', dx:  80, dy: 52, angle:  0.28, w: 200, h: 228),
    _CardCfg(image: 'assets/images/onboarding2.webp', dx:  -5, dy: -20, angle: -0.06, w: 235, h: 265, front: true),
  ],
  // Page 2 — img3 front, img1 back-left, img2 back-right
  [
    _CardCfg(image: 'assets/images/onboarding1.webp', dx: -88, dy: 40, angle: -0.30, w: 198, h: 225),
    _CardCfg(image: 'assets/images/onboarding2.webp', dx:  76, dy: 46, angle:  0.18, w: 200, h: 228),
    _CardCfg(image: 'assets/images/onbording3.webp',  dx:   8, dy: -22, angle:  0.08, w: 235, h: 265, front: true),
  ],
];

// ── Screen ─────────────────────────────────────────────────────────────────────

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with TickerProviderStateMixin {
  int _currentPage = 0;
  late final AnimationController _animController;
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    // Continuous gentle float for the front card
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      setState(() => _currentPage++);
      _animController
        ..reset()
        ..forward();
    } else {
      context.go('/login');
    }
  }

  void _onHorizontalSwipe(DragEndDetails details) {
    if (details.primaryVelocity == null) return;
    if (details.primaryVelocity! < -300 && _currentPage < _pages.length - 1) {
      _next();
    } else if (details.primaryVelocity! > 300 && _currentPage > 0) {
      setState(() => _currentPage--);
      _animController
        ..reset()
        ..forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return GestureDetector(
      onHorizontalDragEnd: _onHorizontalSwipe,
      child: Scaffold(
        backgroundColor: themeMode.backgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              // ── Image area ───────────────────────────────────────
              Expanded(
                flex: 11,
                child: _ImageStack(
                  key: ValueKey(_currentPage),
                  pageIndex: _currentPage,
                  animController: _animController,
                  floatController: _floatController,
                  themeMode: themeMode,
                ),
              ),

              // ── Text content ─────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.12),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: _TextContent(
                    key: ValueKey(_currentPage),
                    page: _pages[_currentPage],
                    themeMode: themeMode,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ── Progress dots ────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (i) => _Dot(isActive: i == _currentPage, themeMode: themeMode),
                ),
              ),

              const SizedBox(height: 24),

              // ── Button ───────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeMode.buttonColorBackground,
                      foregroundColor: themeMode.buttonColorForeground,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        key: ValueKey(_currentPage),
                        _currentPage == _pages.length - 1
                            ? 'Commencer'
                            : 'Suivant  →',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Image Stack ────────────────────────────────────────────────────────────────

class _ImageStack extends StatelessWidget {
  final int pageIndex;
  final AnimationController animController;
  final AnimationController floatController;
  final AppThemeMode themeMode;

  const _ImageStack({
    super.key,
    required this.pageIndex,
    required this.animController,
    required this.floatController,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    final cards     = _cardLayouts[pageIndex];
    final backLeft  = cards[0];
    final backRight = cards[1];
    final front     = cards[2];

    return SizedBox.expand(
      child: Stack(
        alignment: Alignment.center,
        children: [

          // ── Blob ────────────────────────────────────────────────
          Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              color: themeMode.infoCardColor,
              shape: BoxShape.circle,
            ),
          )
              .animate(controller: animController)
              .scale(
                begin: const Offset(0.4, 0.4),
                end: const Offset(1, 1),
                duration: 650.ms,
                curve: Curves.elasticOut,
              )
              .fadeIn(duration: 300.ms),

          // ── Back-left card ───────────────────────────────────────
          Transform.translate(
            offset: Offset(backLeft.dx, backLeft.dy),
            child: Transform.rotate(
              angle: backLeft.angle,
              child: _PhotoCard(cfg: backLeft, themeMode: themeMode),
            ),
          )
              .animate(controller: animController)
              .slideX(
                begin: -1.2,
                end: 0,
                duration: 620.ms,
                delay: 60.ms,
                curve: Curves.easeOutBack,
              )
              .rotate(begin: -0.15, end: 0, duration: 620.ms, delay: 60.ms)
              .fadeIn(duration: 350.ms, delay: 60.ms),

          // ── Back-right card ──────────────────────────────────────
          Transform.translate(
            offset: Offset(backRight.dx, backRight.dy),
            child: Transform.rotate(
              angle: backRight.angle,
              child: _PhotoCard(cfg: backRight, themeMode: themeMode),
            ),
          )
              .animate(controller: animController)
              .slideX(
                begin: 1.2,
                end: 0,
                duration: 620.ms,
                delay: 60.ms,
                curve: Curves.easeOutBack,
              )
              .rotate(begin: 0.15, end: 0, duration: 620.ms, delay: 60.ms)
              .fadeIn(duration: 350.ms, delay: 60.ms),

          // ── Front card + continuous float ────────────────────────
          AnimatedBuilder(
            animation: floatController,
            builder: (_, child) {
              final t = floatController.value;
              return Transform.translate(
                offset: Offset(
                  front.dx + sin(t * pi) * 3,
                  front.dy - sin(t * pi) * 9,
                ),
                child: Transform.rotate(
                  angle: front.angle + sin(t * pi) * 0.015,
                  child: child,
                ),
              );
            },
            child: _PhotoCard(cfg: front, themeMode: themeMode)
                .animate(controller: animController)
                .slideY(
                  begin: 0.6,
                  end: 0,
                  duration: 700.ms,
                  delay: 130.ms,
                  curve: Curves.easeOutBack,
                )
                .scale(
                  begin: const Offset(0.75, 0.75),
                  end: const Offset(1, 1),
                  duration: 700.ms,
                  delay: 130.ms,
                  curve: Curves.easeOutBack,
                )
                .fadeIn(duration: 400.ms, delay: 130.ms),
          ),
        ],
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final _CardCfg cfg;
  final AppThemeMode themeMode;

  const _PhotoCard({required this.cfg, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cfg.w,
      height: cfg.h,
      decoration: BoxDecoration(
        color: themeMode.cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: themeMode.cardColor, width: 3),
        boxShadow: [
          BoxShadow(
            color: themeMode.shadowColor,
            blurRadius: cfg.front ? 24 : 14,
            spreadRadius: cfg.front ? 2 : 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: Image.asset(
          cfg.image,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: themeMode.iconBackgroundColor,
            child: Icon(Icons.person, size: 72, color: themeMode.iconColor),
          ),
        ),
      ),
    );
  }
}

// ── Text Content ───────────────────────────────────────────────────────────────

class _TextContent extends StatelessWidget {
  final _PageData page;
  final AppThemeMode themeMode;

  const _TextContent({super.key, required this.page, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text.rich(
          TextSpan(
            text: page.titleStart,
            style:Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: themeMode.secondaryTextColor,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: page.titleHighlight,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: themeMode.primaryTextColor,
                  fontWeight: FontWeight.bold,
                  
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        Text(
          page.description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: themeMode.secondaryTextColor,
          ),
           textAlign: TextAlign.center,
          
        ),
      ],
    );
  }
}

// ── Progress Dot ───────────────────────────────────────────────────────────────

class _Dot extends StatelessWidget {
  final bool isActive;
  final AppThemeMode themeMode;

  const _Dot({required this.isActive, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 28 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? themeMode.primaryTextColor : themeMode.dividerColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
