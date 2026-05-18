import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../shared/widgets/star_field.dart';
import '../../shared/widgets/grid_backdrop.dart';
import '../../shared/widgets/hud_frame.dart';
import '../../shared/widgets/hud_app_bar.dart';
import '../../shared/widgets/stratosphere_drawer.dart';
import '../register/register_form.dart';
import 'sections/schedule_section.dart';
import 'sections/sponsors_section.dart';
import 'sections/faq_section.dart';
import 'sections/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final DateTime _targetTime;
  late final Timer _timer;
  Duration _remaining = Duration.zero;
  bool _menuOpen = false;

  @override
  void initState() {
    super.initState();
    // Fecha real de lanzamiento del evento
    _targetTime = DateTime(2026, 6, 15, 10, 0, 0);
    _tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    final diff = _targetTime.difference(DateTime.now());
    setState(() => _remaining = diff.isNegative ? Duration.zero : diff);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _fmt(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = (d.inMinutes % 60).toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const StarField(),
          const GridBackdrop(),
          SafeArea(
            child: Column(
              children: [
                HudAppBar(onMenuTap: () => setState(() => _menuOpen = true)),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 32),
                              _buildHeroSection(),
                              const SizedBox(height: 32),
                              _buildCountdown(),
                              const SizedBox(height: 40),
                              const RegisterForm()
                                  .animate()
                                  .fadeIn(delay: 800.ms, duration: 600.ms)
                                  .slideY(begin: 0.06, end: 0),
                              const SizedBox(height: 56),
                              const ScheduleSection(),
                              const SizedBox(height: 56),
                              const SponsorsSection(),
                              const SizedBox(height: 56),
                            ],
                          ),
                        ),
                        const FaqSection(),
                        const FooterSection(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_menuOpen)
            StratosphereDrawer(
              onClose: () => setState(() => _menuOpen = false),
            ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'T-MINUS',
          style: AppTypography.xs.copyWith(
            color: AppColors.hudRed,
            letterSpacing: 4,
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: -0.25, end: 0),
        const SizedBox(height: 10),
        Text(
          'PROYECTO ESTRATÓSFERA:\nLANZAMIENTO INMINENTE',
          style: AppTypography.display,
        )
            .animate()
            .fadeIn(delay: 150.ms, duration: 700.ms)
            .slideY(begin: -0.1, end: 0),
        const SizedBox(height: 16),
        Text(
          'Sistema de telemetría activo.\nMisión en preparación.',
          style: AppTypography.small.copyWith(color: AppColors.labelSecondary),
        ).animate().fadeIn(delay: 350.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildCountdown() {
    return HudFrame(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Column(
        children: [
          Text(
            'TIEMPO RESTANTE',
            style: AppTypography.xs.copyWith(
              color: AppColors.labelSecondary,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 14),
          Text(_fmt(_remaining), style: AppTypography.countdown),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.hudRedBright,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'SISTEMAS NOMINALES',
                style: AppTypography.xs.copyWith(
                  color: AppColors.labelTertiary,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 550.ms, duration: 600.ms)
        .slideY(begin: 0.05, end: 0);
  }
}
