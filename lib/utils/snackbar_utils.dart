import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final AppThemeMode themeMode = AppThemeMode.light;
const bool _useOverlayNotifications = false;

enum _OverlayToastType { success, error, info }

void showGlobalSuccessMessage(String message, {String? title}) =>
    _showNotification(message, title: title, type: _OverlayToastType.success);

void showGlobalErrorMessage(String message) =>
    _showNotification(message, title: 'Erreur', type: _OverlayToastType.error);

void showGlobalInfoMessage(String message, {String? title}) =>
    _showNotification(message, title: title, type: _OverlayToastType.info);

void _showNotification(String message, {String? title, required _OverlayToastType type}) {
  final scaffoldState = scaffoldMessengerKey.currentState;

  if (_useOverlayNotifications || scaffoldState == null || !scaffoldState.mounted) {
    _showOverlayToast(message, title: title, type: type);
    return;
  }

  try {
    scaffoldState.hideCurrentSnackBar();
  } catch (_) {}

  WidgetsBinding.instance.addPostFrameCallback((_) {
    Future.delayed(const Duration(milliseconds: 150), () {
      final messenger = scaffoldMessengerKey.currentState;
      if (messenger == null || !messenger.mounted) {
        _showOverlayToast(message, title: title, type: type);
        return;
      }

      final isError = type == _OverlayToastType.error;
      final isSuccess = type == _OverlayToastType.success;
      final color = isError ? AppColors.error : AppColors.primary;
      final icon = isSuccess 
          ? Icons.check_circle_rounded 
          : (isError ? Icons.error_outline_rounded : Icons.info_outline_rounded);

      try {
        messenger.showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null) ...[
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: color,
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                      Text(
                        message,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: themeMode.secondaryTextColor,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            elevation: 3,
            backgroundColor: themeMode.surfaceColor2,
            behavior: SnackBarBehavior.floating,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: themeMode.borderColor, width: 1),
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      } catch (_) {
        _showOverlayToast(message, title: title, type: type);
      }
    });
  });
}

void _showOverlayToast(
  String message, {
  String? title,
  _OverlayToastType type = _OverlayToastType.success,
}) {
  final overlayState = navigatorKey.currentState?.overlay;
  if (overlayState == null) return;

  late final OverlayEntry entry;
  
  entry = OverlayEntry(
    builder: (context) {
      final isError = type == _OverlayToastType.error;
      final isSuccess = type == _OverlayToastType.success;
      final titleText = title ?? (isError ? 'Erreur' : '');
      final color = isError ? AppColors.error : AppColors.primary;
      final icon = isSuccess 
          ? Icons.check_circle_rounded 
          : (isError ? Icons.error_outline_rounded : Icons.info_outline_rounded);

      return Positioned(
        bottom: MediaQuery.of(context).viewInsets.bottom + 100,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: themeMode.surfaceColor2,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: themeMode.borderColor, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: Icon(icon, color: color),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (titleText.isNotEmpty)
                        Text(
                          titleText,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      Text(
                        message,
                        style: TextStyle(color: themeMode.secondaryTextColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  overlayState.insert(entry);
  Future.delayed(const Duration(seconds: 3), () {
    if (entry.mounted) {
      entry.remove();
    }
  });
}