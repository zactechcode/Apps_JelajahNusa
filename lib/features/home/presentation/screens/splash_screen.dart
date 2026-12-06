import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/app_preferences.dart';
import '../widgets/logo_painter.dart';

/// SplashScreen — tampilan visual dari Cholid dengan routing otomatis AppPreferences:
/// • First time install          → Onboarding (/onboarding)
/// • Sudah onboarding, belum login → LoginScreen (/login)
/// • Sudah login sebelumnya       → HomeScreen (/home)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _bootstrap();
    }
  }

  Future<void> _bootstrap() async {
    final assetsFuture = _precacheAssets();
    final routeFuture = _decideInitialRoute();
    final minDelay = Future<void>.delayed(const Duration(milliseconds: 2200));

    await assetsFuture;
    final route = await routeFuture;
    await minDelay;

    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(route);
  }

  Future<void> _precacheAssets() async {
    try {
      await precacheImage(
        const AssetImage('assets/images/logo_jelajahnusa.png'),
        context,
      );
    } catch (_) {}
  }

  Future<String> _decideInitialRoute() async {
    final onboardingDone = await AppPreferences.isOnboardingDone();
    final loggedIn = await AppPreferences.isLoggedIn();

    if (!onboardingDone) {
      return '/onboarding';
    } else if (!loggedIn) {
      return '/login';
    } else {
      return '/home';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, c) {
          final logoSize = (c.biggest.shortestSide * 0.38).clamp(110.0, 220.0);
          final titleSize = (c.maxWidth * 0.09).clamp(26.0, 44.0);

          return Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: c.maxHeight * 0.42,
                child: CustomPaint(painter: MountainPainter()),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: c.maxHeight * 0.12),
                  child: FadeTransition(
                    opacity: _fade,
                    child: ScaleTransition(
                      scale: _scale,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/logo_jelajahnusa.png',
                            width: logoSize,
                            height: logoSize,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stack) => SizedBox(
                              width: logoSize,
                              height: logoSize,
                              child: CustomPaint(painter: LogoPainter()),
                            ),
                          ),
                          const SizedBox(height: 12),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: titleSize,
                                fontWeight: FontWeight.w800,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'Jelajah',
                                  style: TextStyle(color: AppColors.tealDark),
                                ),
                                TextSpan(
                                  text: 'Nusa',
                                  style: TextStyle(color: AppColors.orange),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const Positioned(
                left: 24,
                right: 24,
                bottom: 14,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Jelajahi Indahnya Nusantara Bersama Guide Lokal',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'v1.0.0',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const colors = [
      Color(0xFFD5E3DA),
      Color(0xFFA9CDBE),
      Color(0xFF4FA38B),
      Color(0xFF0B7A67),
    ];
    const tops = [0.15, 0.35, 0.55, 0.75];

    for (int layer = 0; layer < colors.length; layer++) {
      final baseY = size.height * tops[layer];
      final amp = size.height * 0.06;
      final path = Path();
      path.moveTo(0, size.height);
      path.lineTo(0, baseY);

      const segments = 4;
      final w = size.width / segments;
      for (int i = 0; i < segments; i++) {
        final dir = ((i + layer) % 2 == 0) ? -1.0 : 1.0;
        path.quadraticBezierTo(
          w * i + w / 2,
          baseY + dir * amp * 2,
          w * (i + 1),
          baseY,
        );
      }
      path.lineTo(size.width, size.height);
      path.close();

      canvas.drawPath(path, Paint()..color = colors[layer]);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
