import 'dart:math';
import 'package:flutter/material.dart';

/// Utility class for creating responsive text scaling based on screen dimensions
class ScaleSize {
  // Breakpoints for different device types
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1200.0;

  /// Calculates text scale factor based on screen width and density
  ///
  /// [context] - BuildContext to get screen dimensions
  /// [maxTextScaleFactor] - Maximum allowed scale factor (default: 2.0)
  /// [minTextScaleFactor] - Minimum allowed scale factor (default: 0.8)
  /// [considerDensity] - Whether to consider device pixel ratio (default: true)
  ///
  /// Returns a scale factor between min and max values
  static double textScaleFactor(
    BuildContext context, {
    double maxTextScaleFactor = 2.0,
    double minTextScaleFactor = 0.8,
    bool considerDensity = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final devicePixelRatio = mediaQuery.devicePixelRatio;

    // Calculate physical width in inches (assuming 160 DPI as baseline)
    final physicalWidth =
        considerDensity ? (width * devicePixelRatio) / 160 : width;

    // Base scaling on physical dimensions rather than logical pixels
    double val = (physicalWidth / _getBasePhysicalWidth()) * maxTextScaleFactor;

    // Apply density correction for very high or low DPI devices
    if (considerDensity) {
      val = _applyDensityCorrection(val, devicePixelRatio);
    }

    return max(minTextScaleFactor, min(val, maxTextScaleFactor));
  }

  /// Get base physical width in DPI-independent units
  static double _getBasePhysicalWidth() {
    // Equivalent to 1400 logical pixels at standard density (160 DPI)
    return (1400 * 1.0) / 160 * 160; // ~1400 physical units
  }

  /// Apply density correction to prevent extreme scaling on high/low DPI devices
  static double _applyDensityCorrection(
    double scaleFactor,
    double devicePixelRatio,
  ) {
    // Normalize around standard density (1.0 = 160 DPI)
    if (devicePixelRatio > 3.0) {
      // Very high density devices (like flagship phones) - reduce scaling slightly
      return scaleFactor * 0.9;
    } else if (devicePixelRatio < 1.5) {
      // Low density devices - increase scaling slightly
      return scaleFactor * 1.1;
    }
    return scaleFactor;
  }

  /// Returns a TextScaler for easier usage with Text widgets
  ///
  /// [context] - BuildContext to get screen dimensions
  /// [maxTextScaleFactor] - Maximum allowed scale factor (default: 2.0)
  /// [minTextScaleFactor] - Minimum allowed scale factor (default: 0.8)
  static TextScaler getTextScaler(
    BuildContext context, {
    double maxTextScaleFactor = 2.0,
    double minTextScaleFactor = 0.8,
  }) {
    return TextScaler.linear(
      textScaleFactor(
        context,
        maxTextScaleFactor: maxTextScaleFactor,
        minTextScaleFactor: minTextScaleFactor,
      ),
    );
  }

  /// Device-specific text scaling with different breakpoints and density awareness
  ///
  /// Mobile: 0.8x - 1.2x
  /// Tablet: 1.0x - 1.5x
  /// Desktop: 1.2x - 2.0x
  ///
  /// Considers both logical pixels and device density for accurate scaling
  static double getResponsiveScaleFactor(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final devicePixelRatio = mediaQuery.devicePixelRatio;
    final physicalWidth =
        (width * devicePixelRatio) /
        160; // Convert to density-independent units

    double scaleFactor;

    if (width < mobileBreakpoint) {
      // Mobile scaling - consider physical size
      if (physicalWidth < 2.5) {
        // Small phone (< 2.5 inches wide)
        scaleFactor = max(0.7, min(physicalWidth / 2.0, 1.0));
      } else if (physicalWidth < 3.5) {
        // Medium phone (2.5 - 3.5 inches wide)
        scaleFactor = max(0.8, min(physicalWidth / 2.5, 1.1));
      } else {
        // Large phone or phablet (> 3.5 inches wide)
        scaleFactor = max(0.9, min(physicalWidth / 3.0, 1.2));
      }
    } else if (width < tabletBreakpoint) {
      // Tablet scaling
      scaleFactor = max(1.0, min(physicalWidth / 4.0, 1.5));
    } else {
      // Desktop scaling
      scaleFactor = max(1.2, min(physicalWidth / 6.0, 2.0));
    }

    // Apply density correction
    return _applyDensityCorrection(scaleFactor, devicePixelRatio);
  }

  /// Returns a responsive TextScaler using device-specific breakpoints
  static TextScaler getResponsiveTextScaler(BuildContext context) {
    return TextScaler.linear(getResponsiveScaleFactor(context));
  }

  /// Phone-specific scaling that differentiates between small and large phones
  /// This method specifically addresses the issue of same text size on different phone sizes
  static double getPhoneAwareScaleFactor(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;
    final devicePixelRatio = mediaQuery.devicePixelRatio;

    // Calculate physical screen size in inches
    final physicalWidth = (width * devicePixelRatio) / 160;
    final physicalHeight = (height * devicePixelRatio) / 160;
    final diagonalInches =
        sqrt(physicalWidth * physicalWidth + physicalHeight * physicalHeight) /
        160;

    // Only apply to mobile devices
    if (width < mobileBreakpoint) {
      if (diagonalInches < 4.0) {
        // Very small phones (< 4 inches) - iPhone SE, small Android phones
        return 1;
      } else if (diagonalInches < 5.0) {
        // Small phones (4-5 inches) - iPhone 12 mini, compact Android phones
        return 0.85;
      } else if (diagonalInches < 6.0) {
        // Standard phones (5-6 inches) - iPhone 12, standard Android phones
        return 1.0;
      } else if (diagonalInches < 6.5) {
        // Large phones (6-6.5 inches) - iPhone 12 Pro Max, large Android phones
        return 1.1;
      } else {
        // Very large phones/phablets (> 6.5 inches)
        return 1.2;
      }
    }

    // For tablets and desktop, use regular responsive scaling
    return getResponsiveScaleFactor(context);
  }

  /// Returns a TextScaler using phone-aware scaling
  static TextScaler getPhoneAwareTextScaler(BuildContext context) {
    return TextScaler.linear(getPhoneAwareScaleFactor(context));
  }

  /// Custom scaling based on specific width ranges
  ///
  /// [context] - BuildContext to get screen dimensions
  /// [mobileScale] - Scale factor for mobile devices (default: 0.9)
  /// [tabletScale] - Scale factor for tablet devices (default: 1.2)
  /// [desktopScale] - Scale factor for desktop devices (default: 1.5)
  static double getCustomScaleFactor(
    BuildContext context, {
    double mobileScale = 0.9,
    double tabletScale = 1.2,
    double desktopScale = 1.5,
  }) {
    final width = MediaQuery.of(context).size.width;

    if (width < mobileBreakpoint) {
      return mobileScale;
    } else if (width < tabletBreakpoint) {
      return tabletScale;
    } else {
      return desktopScale;
    }
  }

  /// Returns a custom TextScaler with specified scale factors
  static TextScaler getCustomTextScaler(
    BuildContext context, {
    double mobileScale = 0.9,
    double tabletScale = 1.2,
    double desktopScale = 1.5,
  }) {
    return TextScaler.linear(
      getCustomScaleFactor(
        context,
        mobileScale: mobileScale,
        tabletScale: tabletScale,
        desktopScale: desktopScale,
      ),
    );
  }

  /// Helper method to get device type based on screen width
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < mobileBreakpoint) {
      return DeviceType.mobile;
    } else if (width < tabletBreakpoint) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }
}

/// Enum for different device types
enum DeviceType { mobile, tablet, desktop }
