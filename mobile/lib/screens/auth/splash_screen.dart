import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;
    final authProvider = context.read<AuthProvider>();
    await authProvider.init();
    if (!mounted) return;
    if (authProvider.isAuthenticated) {
      if (authProvider.isTechnician) {
        Navigator.pushReplacementNamed(context, AppRoutes.technicianDashboard);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.customerHome);
      }
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Logo dengan Efek Kebakar / Nyala Api ───────────
                _BurningLogo(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Widget Animasi Efek Kebakar / Nyala Api pada Logo ────────────────────────
class _BurningLogo extends StatefulWidget {
  const _BurningLogo();

  @override
  State<_BurningLogo> createState() => _BurningLogoState();
}

class _BurningLogoState extends State<_BurningLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 8.0, end: 26.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withValues(alpha: 0.7),
                  blurRadius: _glowAnimation.value * 1.5,
                  spreadRadius: _glowAnimation.value * 0.5,
                ),
                BoxShadow(
                  color: Colors.deepOrange.withValues(alpha: 0.6),
                  blurRadius: _glowAnimation.value * 2.2,
                  spreadRadius: _glowAnimation.value,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: Image.asset(
        'assets/images/logo.png',
        width: 220,
        height: 220,
        fit: BoxFit.contain,
      ),
    );
  }
}
