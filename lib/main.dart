import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/splash_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: RestoManagerApp()));
}

class RestoManagerApp extends ConsumerWidget {
  const RestoManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ShadApp(
      title: 'RestoManager',
      debugShowCheckedModeBanner: false,
      colorScheme: ShadZincColorScheme.light,
      darkColorScheme: ShadZincColorScheme.dark,
      themeMode: ThemeMode.system,
      theme: ShadThemeData(
        colorScheme: ShadZincColorScheme.light,
        shadGray: const ShadColor(0xFF6B7280),
        fontFamily: 'Inter',
        defaultToastConfig: const ShadToastConfig(
          duration: Duration(seconds: 3),
          alignment: Alignment.bottomRight,
        ),
      ),
      darkTheme: ShadThemeData(
        colorScheme: ShadZincColorScheme.dark,
        shadGray: const ShadColor(0xFF9CA3AF),
        fontFamily: 'Inter',
      ),
      home: const SplashScreen(),
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('hi', 'IN'),
      ],
    );
  }
}