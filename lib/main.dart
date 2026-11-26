import 'package:material_ui/material_ui.dart';

import 'screens/splash_screen.dart';
import 'theme/colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HarmonyApp());
}

class HarmonyApp extends StatelessWidget {
  const HarmonyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harmony',
      debugShowCheckedModeBanner: false,

      themeMode: ThemeMode.dark,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        scaffoldBackgroundColor: HarmonyColors.background,

        colorScheme: const ColorScheme.dark(
          primary: HarmonyColors.primary,
          secondary: HarmonyColors.accent,
          surface: HarmonyColors.surface,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: HarmonyColors.background,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),

        iconTheme: const IconThemeData(color: HarmonyColors.primary),

        fontFamily: 'Roboto',
      ),

      home: const SplashScreen(),
    );
  }
}
