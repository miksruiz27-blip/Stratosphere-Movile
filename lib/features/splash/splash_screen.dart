import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );

    _ctrl.forward();

    // Navegar a home después de 2.4 segundos
    Future.delayed(const Duration(milliseconds: 2400), () {
      if (mounted) context.go('/');
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo
                Image.asset(
                  'assets/logos/conecta_saltillo_icon.png',
                  width: 140,
                  height: 140,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 28),
                // Nombre de la app
                Text(
                  'STRAT',
                  style: AppTypography.display.copyWith(
                    letterSpacing: 12,
                    fontSize: 36,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'PROYECTO ESTRATÓSFERA',
                  style: AppTypography.xs.copyWith(
                    color: AppColors.labelTertiary,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 40),
                // Indicador de carga
                SizedBox(
                  width: 80,
                  child: LinearProgressIndicator(
                    backgroundColor:
                        AppColors.hairline,
                    color: AppColors.hudRed,
                    minHeight: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
