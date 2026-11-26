import 'package:material_ui/material_ui.dart';

class HarmonyColors {
  // Main Colors
  static const Color background = Color(0xFF0F1026);
  static const Color primary = Color(0xFF5B4B8A);
  static const Color accent = Color(0xFFD47FA6);

  // Surface Colors
  static const Color surface = Color(0xFF191A35);
  static const Color muted = Color(0xFF89869F);
  static const Color divider = Color(0xFF292943);

  // Text Colors
  static const Color white = Color(0xFFFFFFFF);

  // Main Gradient
  static const LinearGradient mainGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Cover Gradients
  static const List<LinearGradient> coverGradients = [
    LinearGradient(
      colors: [Color(0xFF5B4B8A), Color(0xFFD47FA6)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF394867), Color(0xFF9BA4B5)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF614051), Color(0xFFB56576)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF355C7D), Color(0xFF6C5B7B)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF3A506B), Color(0xFF5BC0BE)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];
}
