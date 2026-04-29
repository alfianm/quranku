import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _pulseController;
  late AnimationController _particleController;
  
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;
  late Animation<double> _subtitleFade;
  late Animation<double> _shimmerFade;

  static const _tealDark = Color(0xFF0D3B3F);
  static const _teal = Color(0xFF144B50);
  static const _tealMid = Color(0xFF1A5C62);
  static const _gold = Color(0xFFD3A052);

  @override
  void initState() {
    super.initState();

    // Main animation controller (logo + text)
    _mainController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.4, curve: Curves.elasticOut)),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.3, curve: Curves.easeIn)),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.35, 0.55, curve: Curves.easeIn)),
    );
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.35, 0.6, curve: Curves.easeOutCubic)),
    );
    _subtitleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.5, 0.7, curve: Curves.easeIn)),
    );
    _shimmerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.6, 0.85, curve: Curves.easeIn)),
    );

    // Pulse ring animation
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat();

    // Floating particles
    _particleController = AnimationController(vsync: this, duration: const Duration(seconds: 6))
      ..repeat();

    _mainController.forward();

    // Navigate after delay
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(context, PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainScreen(),
          transitionsBuilder: (_, a, __, c) => FadeTransition(opacity: a, child: c),
          transitionDuration: const Duration(milliseconds: 800),
        ));
      }
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ─── Background Gradient ───
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_tealMid, _tealDark, Color(0xFF092A2D)],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // ─── Geometric Pattern Overlay ───
          CustomPaint(
            painter: _GeometricPatternPainter(opacity: 0.04),
            size: size,
          ),

          // ─── Floating Particles ───
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, _) {
              return CustomPaint(
                painter: _ParticlePainter(
                  progress: _particleController.value,
                  screenSize: size,
                ),
                size: size,
              );
            },
          ),

          // ─── Pulse Rings Behind Logo ───
          Center(
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, _) {
                return CustomPaint(
                  painter: _PulseRingPainter(
                    progress: _pulseController.value,
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                  size: const Size(300, 300),
                );
              },
            ),
          ),

          // ─── Center Content ───
          Center(
            child: AnimatedBuilder(
              animation: _mainController,
              builder: (context, _) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Opacity(
                      opacity: _logoFade.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: Container(
                          width: 130, height: 130,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(color: _gold.withValues(alpha: 0.3), blurRadius: 40, spreadRadius: 5),
                              BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 20, offset: const Offset(0, 10)),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Teal inner circle
                              Container(
                                width: 96, height: 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [_tealMid, _tealDark],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(color: _teal.withValues(alpha: 0.4), blurRadius: 15, offset: const Offset(0, 4)),
                                  ],
                                ),
                              ),
                              // Moon + Star icon
                              const Icon(Icons.nightlight_round, color: Colors.white, size: 44),
                              Positioned(
                                top: 28, right: 32,
                                child: Icon(Icons.star_rounded, color: _gold, size: 18),
                              ),
                              // Subtle gold ring
                              Container(
                                width: 104, height: 104,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: _gold.withValues(alpha: 0.25), width: 1.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // App Name
                    SlideTransition(
                      position: _textSlide,
                      child: Opacity(
                        opacity: _textFade.value,
                        child: Text(
                          'QuranKu',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 38, fontWeight: FontWeight.w800, color: Colors.white,
                            letterSpacing: 2, shadows: [
                              Shadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Subtitle
                    Opacity(
                      opacity: _subtitleFade.value,
                      child: Text(
                        'Read • Listen • Reflect',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15, fontWeight: FontWeight.w400, color: _gold.withValues(alpha: 0.8),
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Loading indicator
                    Opacity(
                      opacity: _shimmerFade.value,
                      child: SizedBox(
                        width: 32, height: 32,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withValues(alpha: 0.4)),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // ─── Bottom Mosque Silhouette ───
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: AnimatedBuilder(
              animation: _mainController,
              builder: (context, _) {
                final fade = Tween<double>(begin: 0, end: 1).animate(
                  CurvedAnimation(parent: _mainController, curve: const Interval(0.4, 0.8, curve: Curves.easeIn)),
                );
                return Opacity(
                  opacity: fade.value * 0.08,
                  child: CustomPaint(
                    painter: _MosqueSilhouettePainter(),
                    size: Size(size.width, 120),
                  ),
                );
              },
            ),
          ),

          // ─── Bottom Version Text ───
          Positioned(
            bottom: 40, left: 0, right: 0,
            child: AnimatedBuilder(
              animation: _mainController,
              builder: (context, _) {
                return Opacity(
                  opacity: _shimmerFade.value * 0.5,
                  child: Text(
                    'v1.0.0',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.white.withValues(alpha: 0.3)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Geometric Islamic Pattern ───
class _GeometricPatternPainter extends CustomPainter {
  final double opacity;
  _GeometricPatternPainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    const spacing = 60.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        // 8-pointed star pattern
        final cx = x + spacing / 2;
        final cy = y + spacing / 2;
        final r = spacing / 4;
        for (int i = 0; i < 8; i++) {
          final angle = (pi / 4) * i;
          final ex = cx + r * cos(angle);
          final ey = cy + r * sin(angle);
          canvas.drawLine(Offset(cx, cy), Offset(ex, ey), paint);
        }
        canvas.drawCircle(Offset(cx, cy), r * 0.4, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Floating Particles ───
class _ParticlePainter extends CustomPainter {
  final double progress;
  final Size screenSize;
  _ParticlePainter({required this.progress, required this.screenSize});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(42);
    for (int i = 0; i < 20; i++) {
      final baseX = rng.nextDouble() * screenSize.width;
      final baseY = rng.nextDouble() * screenSize.height;
      final speed = 0.3 + rng.nextDouble() * 0.7;
      final radius = 1.0 + rng.nextDouble() * 2.0;
      final phase = rng.nextDouble() * 2 * pi;

      final x = baseX + sin((progress * 2 * pi * speed) + phase) * 20;
      final y = baseY - (progress * 60 * speed) % screenSize.height;
      final opacity = (0.1 + sin((progress * 2 * pi) + phase).abs() * 0.3);

      final paint = Paint()..color = Colors.white.withValues(alpha: opacity);
      canvas.drawCircle(Offset(x, y < 0 ? y + screenSize.height : y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ─── Pulse Rings ───
class _PulseRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  _PulseRingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    for (int i = 0; i < 3; i++) {
      final p = (progress + i * 0.33) % 1.0;
      final radius = 40 + p * 110;
      final opacity = (1 - p) * 0.08;
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ─── Mosque Silhouette ───
class _MosqueSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final path = Path();
    final w = size.width;
    final h = size.height;

    // Ground
    path.moveTo(0, h);
    path.lineTo(0, h * 0.6);

    // Dome 1
    path.lineTo(w * 0.08, h * 0.6);
    path.quadraticBezierTo(w * 0.12, h * 0.15, w * 0.16, h * 0.6);
    // Minaret 1
    path.lineTo(w * 0.19, h * 0.6);
    path.lineTo(w * 0.19, h * 0.25);
    path.lineTo(w * 0.195, h * 0.1);
    path.lineTo(w * 0.20, h * 0.25);
    path.lineTo(w * 0.20, h * 0.6);

    // Central Dome (large)
    path.lineTo(w * 0.30, h * 0.6);
    path.quadraticBezierTo(w * 0.40, h * -0.2, w * 0.50, h * 0.5);
    path.quadraticBezierTo(w * 0.60, h * -0.2, w * 0.70, h * 0.6);

    // Minaret 2
    path.lineTo(w * 0.80, h * 0.6);
    path.lineTo(w * 0.80, h * 0.25);
    path.lineTo(w * 0.805, h * 0.1);
    path.lineTo(w * 0.81, h * 0.25);
    path.lineTo(w * 0.81, h * 0.6);

    // Dome 2
    path.lineTo(w * 0.84, h * 0.6);
    path.quadraticBezierTo(w * 0.88, h * 0.15, w * 0.92, h * 0.6);

    path.lineTo(w, h * 0.6);
    path.lineTo(w, h);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
