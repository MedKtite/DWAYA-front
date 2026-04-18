import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/frontend/preferences_service.dart';

enum AppThemeMode { light, dark }

extension AppThemeModeExtension on AppThemeMode {
  String get displayName {
    switch (this) {
      case AppThemeMode.light:
        return 'Light';
      case AppThemeMode.dark:
        return 'Dark';
    }
  }

  bool get isLight => this == AppThemeMode.light;
  bool get isDark => this == AppThemeMode.dark;

  // Background colors
  Color get backgroundColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surface;
      case AppThemeMode.dark:
        return const Color(0xFF0E1A1A);
    }
  }

  Color get backgroundColor2 {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLow;
      case AppThemeMode.dark:
        return const Color(0xFF1C2A2A);
    }
  }

  Color get popUpBackgroundColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLowest;
      case AppThemeMode.dark:
        return const Color(0xFF1C2A2A);
    }
  }

  Color get surfaceColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary;
      case AppThemeMode.dark:
        return const Color(0xFF162222);
    }
  }

  Color get surfaceColor2 {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLowest;
      case AppThemeMode.dark:
        return const Color(0xFF1C2A2A);
    }
  }

  Color get cardColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLowest;
      case AppThemeMode.dark:
        return const Color(0xFF0A1414);
    }
  }

  Color get infoCardColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary.withOpacity(0.1);
      case AppThemeMode.dark:
        return const Color(0xFF162222);
    }
  }

  Color get buttonColorBackground {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary;
      case AppThemeMode.dark:
        return const Color(0xFF1C2A2A);
    }
  }

  Color get buttonColorForeground {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onPrimary;
      case AppThemeMode.dark:
        return const Color(0xFF6FF7F3);
    }
  }

  Color get iconBackgroundColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLow;
      case AppThemeMode.dark:
        return const Color(0xFF223232);
    }
  }

  // Text colors
  Color get primaryTextColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary;
      case AppThemeMode.dark:
        return const Color(0xFF6FF7F3);
    }
  }

  Color get headerTitleColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onSurface;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  Color get secondaryTextColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onSurfaceVariant;
      case AppThemeMode.dark:
        return const Color(0xFFBEC8C8);
    }
  }

  Color get hintTextColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onSurfaceVariant;
      case AppThemeMode.dark:
        return const Color(0xFFBEC8C8);
    }
  }

  Color get borderColor {
    switch (this) {
      case AppThemeMode.light:
        return const Color(0xFFBEC8C8);
      case AppThemeMode.dark:
        return const Color(0xFF3F4949);
    }
  }

  Color get dividerColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onSurfaceVariant;
      case AppThemeMode.dark:
        return const Color(0xFF223232);
    }
  }

  // PopUp buttons
  Color get foregroundColorAnuller {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLow;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  Color get backgroundColorAnuller {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.onSurfaceVariant;
      case AppThemeMode.dark:
        return const Color(0xFF1C2A2A);
    }
  }

  // Input field colors
  Color get inputFillColor {
    switch (this) {
      case AppThemeMode.light:
        return const Color(0xFFE4EEEE);
      case AppThemeMode.dark:
        return const Color(0xFF223232);
    }
  }

  Color get inputBorderColor {
    switch (this) {
      case AppThemeMode.light:
        return const Color(0xFFBEC8C8);
      case AppThemeMode.dark:
        return const Color(0xFF3F4949);
    }
  }

  Color get errorColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.error;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  // Navigation colors
  Color get navBarColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surface.withOpacity(0.7);
      case AppThemeMode.dark:
        return const Color(0xFF0E1A1A).withOpacity(0.7);
    }
  }

  Color get drawerColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.surfaceContainerLowest;
      case AppThemeMode.dark:
        return const Color(0xFF162222);
    }
  }

  Color get iconBackgroundColorRed {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.error;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  Color get logoutButtonColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.error;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  // Shadow colors
  Color get shadowColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary.withOpacity(0.08);
      case AppThemeMode.dark:
        return AppColors.primary.withOpacity(0.2);
    }
  }

  // Icon colors
  Color get iconColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary.withOpacity(0.5);
      case AppThemeMode.dark:
        return const Color(0xFFBEC8C8);
    }
  }

  Color get secondIconColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.tertiary;
      case AppThemeMode.dark:
        return const Color(0xFF3F4949);
    }
  }

  Color get buttonOrangeColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.tertiary;
      case AppThemeMode.dark:
        return const Color(0xFFDCE4E4);
    }
  }

  Color get primaryBackButton {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary;
      case AppThemeMode.dark:
        return const Color(0xFFBEC8C8);
    }
  }

  Color get activeIconColor {
    switch (this) {
      case AppThemeMode.light:
        return AppColors.primary;
      case AppThemeMode.dark:
        return const Color(0xFF6FF7F3);
    }
  }

  static of(BuildContext context) {}
}

class ThemeModeNotifier extends StateNotifier<AppThemeMode> {
  ThemeModeNotifier() : super(AppThemeMode.light) {
    // Load persisted theme mode asynchronously
    _loadPersistedTheme();
  }

  Future<void> _loadPersistedTheme() async {
    try {
      final prefs = PreferencesService();
      final mode = await prefs.getAppThemeMode();
      if (mode != null) {
        if (mode == 'dark') {
          state = AppThemeMode.dark;
        } else {
          state = AppThemeMode.light;
        }
      }
    } catch (_) {
      // ignore errors and keep default
    }
  }

  void setThemeMode(AppThemeMode mode) {
    state = mode;
    // persist selection
    try {
      final prefs = PreferencesService();
      prefs.setAppThemeMode(mode == AppThemeMode.dark ? 'dark' : 'light');
    } catch (_) {}
  }

  void toggleThemeMode() {
    state =
        state == AppThemeMode.light ? AppThemeMode.dark : AppThemeMode.light;
    try {
      final prefs = PreferencesService();
      prefs.setAppThemeMode(state == AppThemeMode.dark ? 'dark' : 'light');
    } catch (_) {}
  }

  void setLight() {
    state = AppThemeMode.light;
    try {
      final prefs = PreferencesService();
      prefs.setAppThemeMode('light');
    } catch (_) {}
  }

  void setDark() {
    state = AppThemeMode.dark;
    try {
      final prefs = PreferencesService();
      prefs.setAppThemeMode('dark');
    } catch (_) {}
  }

  // Check if currently in dark mode
  bool get isDarkMode => state == AppThemeMode.dark;

  // Check if currently in light mode
  bool get isLightMode => state == AppThemeMode.light;
}

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, AppThemeMode>(
      (ref) => ThemeModeNotifier(),
    );

// Provider to check if dark mode is active
final isDarkModeProvider = Provider<bool>((ref) {
  final themeMode = ref.watch(themeModeProvider);
  return themeMode.isDark;
});

// Provider to check if light mode is active
final isLightModeProvider = Provider<bool>((ref) {
  final themeMode = ref.watch(themeModeProvider);
  return themeMode.isLight;
});

// Global method to toggle theme mode
void toggleAppThemeMode(WidgetRef ref) {
  ref.read(themeModeProvider.notifier).toggleThemeMode();
}

// Global method to set specific theme mode
void setAppThemeMode(WidgetRef ref, AppThemeMode mode) {
  ref.read(themeModeProvider.notifier).setThemeMode(mode);
}

// Global method to check current theme mode
AppThemeMode getCurrentThemeMode(WidgetRef ref) {
  return ref.read(themeModeProvider);
}
