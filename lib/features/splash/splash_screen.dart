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
  late final Animation<double> _fadePoweredBy;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.75, curve: Curves.easeIn),
    );
    _scale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOutCubic),
      ),
    );
    _fadePoweredBy = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.55, 1.0, curve: Curves.easeIn),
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
      body: Stack(
        children: [
          // ── Contenido principal centrado ────────────────────────────────
          Center(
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
                        backgroundColor: AppColors.hairline,
                        color: AppColors.hudRed,
                        minHeight: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Powered by — anclado al fondo ───────────────────────────────
          Positioned(
            bottom: 44,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fadePoweredBy,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'POWERED BY',
                    style: AppTypography.xs.copyWith(
                      color: AppColors.labelTertiary,
                      fontSize: 10,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Equipo: TEC Saltillo Space
                      Image.asset(
                        'assets/logos/burro.jpg',
                        height: 64,
                        width: 64,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 18),
                      // Separador hairline
                      Container(
                        width: 1,
                        height: 36,
                        color: AppColors.hairline,
                      ),
                      const SizedBox(width: 18),
                      // Patrocinador
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/logos/logoraro.jpg',
                          height: 52,
                          width: 52,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
