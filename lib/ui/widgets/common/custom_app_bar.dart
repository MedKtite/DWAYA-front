import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  final String? titleText;
  final Widget? title;
  final bool centerTitle;
  final List<Widget>? actions;
  final IconData leadingIcon;
  final VoidCallback? onLeadingPressed;
  final bool showMenuIcon;
  final VoidCallback? onMenuPressed;
  final double? scrolledUnderElevation;
  final Color? backgroundColor;

  const CustomAppBar({
    super.key,
    this.titleText,
    this.title,
    this.centerTitle = false,
    this.actions,
    this.leadingIcon = Icons.arrow_back,
    this.onLeadingPressed,
    this.showMenuIcon = false,
    this.onMenuPressed,
    this.scrolledUnderElevation,
    this.backgroundColor,
  }) : assert(
         titleText != null || title != null,
         'Either titleText or title must be provided',
       );

  @override
  ConsumerState<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends ConsumerState<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final isSmallScreen = screenWidth < 420;
    final horizontalPadding = screenWidth > 600 ? 14.0 : 12.0;

    final themeMode = ref.watch(themeModeProvider);

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top:
                Theme.of(context).platform == TargetPlatform.android
                    ? 10.0
                    : 0.0,
            left: horizontalPadding,
            right: horizontalPadding,
          ),
          child: AppBar(
            elevation: 0,
            scrolledUnderElevation: widget.scrolledUnderElevation ?? 0,
            centerTitle: widget.centerTitle,
            leadingWidth: isSmallScreen ? 40 : 44,

            title:
                widget.title ??
                Text(
                  widget.titleText ?? '',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: themeMode.headerTitleColor,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            backgroundColor:
               Colors.transparent,
            foregroundColor: themeMode.headerTitleColor,
            systemOverlayStyle:
                themeMode.isDark
                    ? SystemUiOverlayStyle.light
                    : SystemUiOverlayStyle.dark,
            actions: [
              if (widget.actions != null) ...widget.actions!,
              if (widget.showMenuIcon)
                GestureDetector(
                  onTap: widget.onMenuPressed ??
                      () {
                        if (Scaffold.of(context).hasEndDrawer) {
                          Scaffold.of(context).openEndDrawer();
                        } else {
                          Scaffold.of(context).openDrawer();
                        }
                      },
                  child: Container(
                    margin: EdgeInsets.only(right: horizontalPadding / 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color:   themeMode.backgroundColor,
                      shape: BoxShape.circle,
                    
                    
                    ),
                    child: const Icon(Icons.menu, color: Colors.black87, size: 22),
                  ),
                ),
            ],
            leading: GestureDetector(
              onTap: widget.onLeadingPressed ?? () {
                try {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    try {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else if (context.canPop()) {
                        context.pop();
                      } else {
                        context.push('/home');
                      }
                    } catch (e) {
                      context.push('/home');
                    }
                  });
                } catch (e) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.push('/home');
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: themeMode.backgroundColor,
                  shape: BoxShape.circle,
                   
                ),
                child: Icon(widget.leadingIcon, color: Colors.black87, size: 22),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
