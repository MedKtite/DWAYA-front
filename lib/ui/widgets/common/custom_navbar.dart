import 'dart:ui';

import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

// ─── nav item data ─────────────────────────────────────────────────────────
const _kItems = [
  _Item(Icons.home_rounded,      'Accueil',   '/home',     false),
  _Item(Icons.search_rounded,    'Recherche', null,        false),
  _Item(Icons.sensors,           'SOS',       null,        true),
  _Item(Icons.shopping_bag,      'Boutique',  '/shop',     false),
  _Item(Icons.person_rounded,    'Profil',    '/profile',  false),
];

class _Item {
  final IconData icon;
  final String label;
  final String? route;
  final bool isSos;
  const _Item(this.icon, this.label, this.route, this.isSos);
}

// ─── widget ────────────────────────────────────────────────────────────────
class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final AppThemeMode themeMode;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: _Bar(
          currentIndex: currentIndex,
          onTap: onTap,
          themeMode: themeMode,
        ),
      ),
    );
  }
}

// ─── frosted glass bar ─────────────────────────────────────────────────────
class _Bar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final AppThemeMode themeMode;

  const _Bar({
    required this.currentIndex,
    required this.onTap,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: themeMode.shadowColor,
            blurRadius: 32,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                themeMode.cardColor.withValues(alpha: 0.94),
                Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: themeMode.borderColor.withValues(alpha: 0.2),
                width: 0.5,
              ),
            ),
            child: Row(
              children: List.generate(_kItems.length, (i) {
                final item = _kItems[i];
                final selected = currentIndex == i;

                if (item.isSos) {
                  return Expanded(
                    child: _SosButton(
                      isSelected: selected,
                      onTap: () {
                        HapticFeedback.heavyImpact();
                        onTap(i);
                        if (item.route != null) context.go(item.route!);
                      },
                    ),
                  );
                }

                return Expanded(
                  child: Semantics(
                    label: item.label,
                    selected: selected,
                    button: true,
                    child: _NavItem(
                      icon: item.icon,
                      label: item.label,
                      selected: selected,
                      activeColor: themeMode.activeIconColor,
                      inactiveColor: themeMode.secondaryTextColor,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        onTap(i);
                        if (item.route != null) context.go(item.route!);
                      },
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── regular nav item ──────────────────────────────────────────────────────
class _NavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _press;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _press, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color =
        widget.selected ? widget.activeColor : widget.inactiveColor;

    return GestureDetector(
      onTapDown: (_) => _press.forward(),
      onTapUp: (_) {
        _press.reverse();
        widget.onTap();
      },
      onTapCancel: () => _press.reverse(),
      behavior: HitTestBehavior.opaque,
      child: ScaleTransition(
        scale: _scale,
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // icon with animated capsule highlight
              AnimatedContainer(
                duration: const Duration(milliseconds: 230),
                curve: Curves.easeOutCubic,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  color: widget.selected
                      ? widget.activeColor.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedScale(
                  scale: widget.selected ? 1.1 : 1.0,
                  duration: const Duration(milliseconds: 230),
                  curve: Curves.easeOutBack,
                  child: Icon(widget.icon, size: 21, color: color),
                ),
              ),
              const SizedBox(height: 3),
              // label
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 10,
                  height: 1,
                  color: color,
                  fontWeight: widget.selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
                child: Text(widget.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── SOS button ────────────────────────────────────────────────────────────
class _SosButton extends StatefulWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const _SosButton({required this.isSelected, required this.onTap});

  @override
  State<_SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends State<_SosButton>
    with TickerProviderStateMixin {
  late final AnimationController _pulse;
  late final AnimationController _press;
  late final Animation<double> _pressScale;

  static const _red = Color(0xFFEF4444);
  static const _redDark = Color(0xFFDC2626);

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
    );
    _pressScale = Tween<double>(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _press, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'SOS — Urgence',
      button: true,
      child: GestureDetector(
        onTapDown: (_) => _press.forward(),
        onTapUp: (_) {
          _press.reverse();
          widget.onTap();
        },
        onTapCancel: () => _press.reverse(),
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          height: double.infinity,
          child: Center(
            child: ScaleTransition(
              scale: _pressScale,
              child: SizedBox(
                width: 52,
                height: 52,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // pulse ring
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (_, __) {
                        final t = _pulse.value;
                        return Opacity(
                          opacity: (1.0 - t) *
                              (widget.isSelected ? 0.55 : 0.32),
                          child: Transform.scale(
                            scale: 0.72 + t * 0.68,
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: _red,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    // core circle button
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 230),
                      curve: Curves.easeOutBack,
                      width: widget.isSelected ? 46 : 42,
                      height: widget.isSelected ? 46 : 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [_red, _redDark],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _red.withValues(alpha: 0.45),
                            blurRadius: 14,
                            spreadRadius: 0,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.sensors, size: 17, color: Colors.white),
                          SizedBox(height: 1),
                          Text(
                            'SOS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Manrope',
                              letterSpacing: 0.6,
                              height: 1,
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
    );
  }
}
