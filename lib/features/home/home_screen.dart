import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../shared/widgets/hud_frame.dart';
import '../../shared/widgets/pulsing_dot.dart';
import '../home/sections/sponsors_section.dart';
import '../register/register_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final DateTime _targetTime;
  late final Timer _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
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

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                const SponsorsSection(),
                const SizedBox(height: 48),
              ],
            ),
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
    final days = _remaining.inDays;
    final hours = _remaining.inHours % 24;
    final minutes = _remaining.inMinutes % 60;
    final seconds = _remaining.inSeconds % 60;

    return HudFrame(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        children: [
          Text(
            'TIEMPO RESTANTE',
            style: AppTypography.xs.copyWith(
              color: AppColors.labelSecondary,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CountUnit(
                value: days.toString().padLeft(2, '0'),
                label: 'DÍAS',
              ),
              const _Colon(),
              _CountUnit(
                value: hours.toString().padLeft(2, '0'),
                label: 'HRS',
              ),
              const _Colon(),
              _CountUnit(
                value: minutes.toString().padLeft(2, '0'),
                label: 'MIN',
              ),
              const _Colon(),
              _CountUnit(
                value: seconds.toString().padLeft(2, '0'),
                label: 'SEG',
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PulsingDot(color: AppColors.hudRedBright),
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

// ── Countdown helpers ──────────────────────────────────────────────────────────

class _CountUnit extends StatelessWidget {
  final String value;
  final String label;

  const _CountUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppTypography.countdown.copyWith(fontSize: 38),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: AppTypography.xs.copyWith(
            color: AppColors.labelTertiary,
            fontSize: 9,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon();

  @override
  Widget build(BuildContext context) {
    return Padding(
      // bottom offset compensates for the label below each unit
      padding: const EdgeInsets.only(bottom: 18, left: 6, right: 6),
      child: Text(
        ':',
        style: AppTypography.countdown.copyWith(
          color: AppColors.hudRedDim,
          fontSize: 38,
        ),
      ),
    );
  }
}
