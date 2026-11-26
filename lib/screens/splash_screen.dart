import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import '../widgets/guitar_painter.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _guitarController;
  late AnimationController _orbitController;
  late AnimationController _titleController;

  late Animation<double> _guitarScale;
  late Animation<double> _guitarFloat;

  late Animation<double> _titleOpacity;
  late Animation<double> _titleScale;

  @override
  void initState() {
    super.initState();

    // Guitar animation
    _guitarController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _guitarScale = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _guitarController, curve: Curves.easeInOut),
    );

    _guitarFloat = Tween<double>(begin: 6, end: -6).animate(
      CurvedAnimation(parent: _guitarController, curve: Curves.easeInOut),
    );

    _guitarController.repeat(reverse: true);

    // Musical chords orbit animation
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );

    _orbitController.repeat();

    // Harmony title animation
    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _titleOpacity = CurvedAnimation(
      parent: _titleController,
      curve: Curves.easeIn,
    );

    _titleScale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeOutBack),
    );

    _startSplashSequence();
  }

  // Control splash timing and navigation
  Future<void> _startSplashSequence() async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;

    _titleController.forward();

    await Future.delayed(const Duration(milliseconds: 3300));

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 900),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const MainScreen();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  // Build one musical chord
  Widget _buildChord(String chord, double angle) {
    return AnimatedBuilder(
      animation: _orbitController,
      builder: (context, child) {
        final currentAngle = angle + (_orbitController.value * 2 * math.pi);

        const radius = 125.0;
        const center = 150.0;

        final x = center + radius * math.cos(currentAngle);
        final y = center + radius * math.sin(currentAngle);

        return Positioned(left: x - 20, top: y - 15, child: child!);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: HarmonyColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: HarmonyColors.accent.withValues(alpha: 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: HarmonyColors.accent.withValues(alpha: 0.12),
              blurRadius: 12,
            ),
          ],
        ),
        child: Text(
          chord,
          style: const TextStyle(
            color: HarmonyColors.accent,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HarmonyColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F1026), Color(0xFF19152F), Color(0xFF0F1026)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Guitar and orbiting chords
                SizedBox(
                  width: 300,
                  height: 300,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Animated guitar
                      Center(
                        child: AnimatedBuilder(
                          animation: _guitarController,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _guitarFloat.value),
                              child: Transform.scale(
                                scale: _guitarScale.value,
                                child: child,
                              ),
                            );
                          },
                          child: CustomPaint(
                            size: const Size(280, 280),
                            painter: GuitarPainter(),
                          ),
                        ),
                      ),

                      // Orbiting chords
                      _buildChord('C', 0),
                      _buildChord('G', math.pi / 3),
                      _buildChord('Am', 2 * math.pi / 3),
                      _buildChord('F', math.pi),
                      _buildChord('Em', 4 * math.pi / 3),
                      _buildChord('D', 5 * math.pi / 3),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // Harmony title
                FadeTransition(
                  opacity: _titleOpacity,
                  child: ScaleTransition(
                    scale: _titleScale,
                    child: ShaderMask(
                      shaderCallback: (bounds) {
                        return HarmonyColors.mainGradient.createShader(bounds);
                      },
                      child: const Text(
                        'Harmony',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Subtitle
                FadeTransition(
                  opacity: _titleOpacity,
                  child: const Text(
                    'Feel the rhythm. Live the music.',
                    style: TextStyle(
                      color: HarmonyColors.muted,
                      fontSize: 13,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),

                const SizedBox(height: 45),

                // Loading indicator
                FadeTransition(
                  opacity: _titleOpacity,
                  child: SizedBox(
                    width: 35,
                    height: 35,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: HarmonyColors.accent,
                      backgroundColor: HarmonyColors.primary.withValues(
                        alpha: 0.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _guitarController.dispose();
    _orbitController.dispose();
    _titleController.dispose();

    super.dispose();
  }
}
