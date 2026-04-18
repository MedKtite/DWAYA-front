import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/utils/configs/router.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: DwayaApp(),
    ),
  );
}

class DwayaApp extends ConsumerWidget {
  const DwayaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final textScale = ref.watch(textSizeProvider).scaleFactor;

    return MaterialApp.router(
      title: 'Dwaya',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: scaffoldMessengerKey,
      theme: getLightTheme(context, textScale: textScale),
      darkTheme: getDarkTheme(context, textScale: textScale),
      themeMode: themeMode.isLight ? ThemeMode.light : ThemeMode.dark,
      routerConfig: router,
    );
  }
}
