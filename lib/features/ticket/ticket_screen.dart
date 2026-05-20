import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/providers/character_provider.dart';
import '../../core/providers/gold_reward_provider.dart';
import '../../shared/widgets/star_field.dart';
import '../register/register_form.dart' show currentTicketProvider;
import '../../shared/widgets/grid_backdrop.dart';
import '../../shared/widgets/hud_app_bar.dart';
import '../../shared/widgets/hud_snack_bar.dart';
import 'character_carousel.dart';

const _orange = Color(0xFFF97316);
const _ticketBg = Color(0xFF16161a);

// ─────────────────────────────────────────────────────────────────────────────
// Screen
// ─────────────────────────────────────────────────────────────────────────────

class TicketScreen extends ConsumerStatefulWidget {
  final String ticketId;
  final String? ownerName;

  const TicketScreen({
    super.key,
    required this.ticketId,
    this.ownerName,
  });

  @override
  ConsumerState<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends ConsumerState<TicketScreen> {
  final _ticketKey = GlobalKey();

  Future<void> _captureAndShare() async {
    HapticFeedback.mediumImpact();
    try {
      final boundary =
          _ticketKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();
      await Share.shareXFiles(
        [XFile.fromData(pngBytes, mimeType: 'image/png', name: 'ticket.png')],
        text: 'Mi ticket Proyecto Estratósfera 🚀',
      );
    } catch (_) {
      if (mounted) showHudSnackBar(context, 'No se pudo exportar el ticket');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ticket = ref.watch(currentTicketProvider);
    final selectedChar = ref.watch(selectedCharacterProvider);
    final isGold = ref.watch(goldRewardProvider);

    final displayName =
        ticket?.displayName ?? widget.ownerName ?? 'TRIPULANTE';
    final ticketId = ticket?.ticketId ?? widget.ticketId;
    final ticketNumber = ticket?.ticketNumber ?? 42;
    final serialNumber = '#${ticketNumber.toString().padLeft(6, '0')}';
    // QR incluye el personaje elegido
    final qrData = '$ticketId:CHAR_$selectedChar';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const StarField(),
          const GridBackdrop(),
          SafeArea(
            child: Column(
              children: [
                HudAppBar(
                  trailing: GestureDetector(
                    onTap: () => context.go('/'),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.labelSecondary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          'BOARDING PASS',
                          style: AppTypography.xs.copyWith(
                            color: _orange,
                            letterSpacing: 4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'PROYECTO ESTRATÓSFERA',
                          style: AppTypography.h2,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        RepaintBoundary(
                          key: _ticketKey,
                          child: _TicketCard(
                            displayName: displayName,
                            ticketId: qrData,
                            serialNumber: serialNumber,
                            selectedChar: selectedChar,
                            isGoldUnlocked: isGold,
                            onCharacterChanged: (i) => ref
                                .read(selectedCharacterProvider.notifier)
                                .select(i),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.hudRed,
                            ),
                            onPressed: () async {
                              HapticFeedback.lightImpact();
                              try {
                                await Share.share(
                                  'Mi ticket Stratosphere: $ticketId\n'
                                  '${displayName.toUpperCase()} · $serialNumber',
                                );
                              } catch (_) {
                                if (context.mounted) {
                                  showHudSnackBar(context, 'No se pudo compartir');
                                }
                              }
                            },
                            child: Text(
                              'COMPARTIR',
                              style: AppTypography.xs.copyWith(
                                letterSpacing: 1.5,
                                color: AppColors.labelPrimary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                  color: AppColors.labelSecondary),
                            ),
                            onPressed: _captureAndShare,
                            child: Text(
                              'Descargar PNG',
                              style: AppTypography.xs.copyWith(
                                letterSpacing: 1.5,
                                color: AppColors.labelSecondary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Sección Gold ───────────────────────────────
                        if (isGold)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                  color: const Color(0xFFFFD700)
                                      .withValues(alpha: 0.5)),
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFFFD700).withValues(alpha: 0.08),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.star,
                                    color: Color(0xFFFFD700), size: 14),
                                const SizedBox(width: 8),
                                Text(
                                  'ESTATUS GOLD ACTIVO',
                                  style: AppTypography.xs.copyWith(
                                    color: const Color(0xFFFFD700),
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: const Color(0xFFFFD700)
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                              onPressed: () => context.push('/game'),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.star_outline,
                                      color: Color(0xFFFFD700), size: 16),
                                  const SizedBox(width: 8),
                                  Text(
                                    'DESBLOQUEAR ESTATUS GOLD',
                                    style: AppTypography.xs.copyWith(
                                      color: const Color(0xFFFFD700),
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => context.go('/'),
                          child: Text(
                            'Reservar el mío',
                            style: AppTypography.small.copyWith(
                              color: AppColors.labelTertiary,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.labelTertiary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _TicketCard
// ─────────────────────────────────────────────────────────────────────────────

class _TicketCard extends StatelessWidget {
  final String displayName;
  final String ticketId;
  final String serialNumber;
  final int selectedChar;
  final bool isGoldUnlocked;
  final ValueChanged<int> onCharacterChanged;

  const _TicketCard({
    required this.displayName,
    required this.ticketId,
    required this.serialNumber,
    required this.selectedChar,
    required this.isGoldUnlocked,
    required this.onCharacterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _CornerTicksPainter(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _ticketBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
          boxShadow: [
            BoxShadow(
              color: _orange.withValues(alpha: 0.18),
              blurRadius: 32,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Sección 1: QR + nombre ──────────────────────────────────────
            _SectionHeader(label: 'SECURITY CLEARANCE', dotted: true),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: QrImageView(
                  data: ticketId,
                  version: QrVersions.auto,
                  size: 180,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Identity badge
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C1209),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _orange.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFBBF24),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      'IDENTITY VERIFIED',
                      style: AppTypography.xs.copyWith(
                        color: const Color(0xFFFBBF24),
                        letterSpacing: 2,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'PASSENGER NAME',
              style: AppTypography.xs.copyWith(
                color: AppColors.labelTertiary,
                letterSpacing: 2.5,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              displayName.toUpperCase(),
              style: AppTypography.h1.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: AppColors.labelPrimary,
              ),
            ),
            const SizedBox(height: 24),
            const _PerforatedDivider(),
            const SizedBox(height: 24),

            // ── Sección 2: misión ─────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'STRATOSPHERE PROJECT',
                        style: AppTypography.xs.copyWith(
                          color: _orange,
                          letterSpacing: 2,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'MISION\nESTRATOSFERA',
                        style: AppTypography.h1.copyWith(
                          height: 1.1,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'FLIGHT NO.',
                        style: AppTypography.xs.copyWith(
                          color: AppColors.labelTertiary,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ES-2026-02',
                        style: AppTypography.small.copyWith(
                          color: AppColors.labelPrimary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Specs row — IntrinsicHeight solo aquí (todos Expanded, sin painters)
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                        child: _SpecCol(
                            'LAUNCH SITE', 'ESTACION\nALFA-1')),
                    const VerticalDivider(
                        color: Colors.white12, thickness: 1, width: 1),
                    Expanded(
                        child: _SpecCol('ORBIT LEVEL', 'STRATO-04')),
                    const VerticalDivider(
                        color: Colors.white12, thickness: 1, width: 1),
                    Expanded(
                        child:
                            _SpecCol('CLASS', 'SCIENTIFIC\nOBS.')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const _PerforatedDivider(),
            const SizedBox(height: 24),

            // ── Sección 3: serial + astronauta + status ──────────────────────
            Row(
              children: [
                const Icon(Icons.diamond, color: _orange, size: 14),
                const SizedBox(width: 6),
                Text(
                  'ESTRATOSFERA',
                  style: AppTypography.xs.copyWith(
                    color: _orange,
                    letterSpacing: 2.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LAUNCH DATE',
                      style: AppTypography.xs.copyWith(
                        color: AppColors.labelTertiary,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ENERO 2026',
                      style: AppTypography.small.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'SERIAL NUMBER',
                      style: AppTypography.xs.copyWith(
                        color: AppColors.labelTertiary,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    isGoldUnlocked
                        ? ShaderMask(
                            shaderCallback: (bounds) =>
                                const LinearGradient(
                              colors: [
                                Color(0xFFFFD700),
                                Color(0xFFFFF8DC),
                                Color(0xFFB8860B),
                              ],
                            ).createShader(bounds),
                            child: Text(
                              '$serialNumber-GOLD',
                              style: AppTypography.countdown.copyWith(
                                color: Colors.white,
                                fontSize: 20,
                                letterSpacing: 1.5,
                              ),
                            ),
                          )
                        : Text(
                            serialNumber,
                            style: AppTypography.countdown.copyWith(
                              color: _orange,
                              fontSize: 28,
                              letterSpacing: 2,
                            ),
                          ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            // ── Carrusel de personajes ────────────────────────────────────────
            CharacterCarousel(
              initialIndex: selectedChar,
              isGoldUnlocked: isGoldUnlocked,
              onChanged: onCharacterChanged,
            ),
            const SizedBox(height: 24),
            // Status block
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                children: [
                  _StatusRow(
                    label: 'SYSTEM CHECK',
                    value: 'OK',
                    color: const Color(0xFF22C55E),
                  ),
                  const SizedBox(height: 8),
                  _StatusRow(
                    label: 'FUELING',
                    value: 'STANDBY',
                    color: _orange,
                  ),
                  const SizedBox(height: 8),
                  _StatusRow(
                    label: 'TRAJECTORY',
                    value: 'LOCKED',
                    color: _orange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helper widgets
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String label;
  final bool dotted;

  const _SectionHeader({required this.label, this.dotted = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.xs.copyWith(
            color: AppColors.labelTertiary,
            letterSpacing: 2.5,
          ),
        ),
        if (dotted) ...[
          const SizedBox(width: 10),
          for (int i = 0; i < 3; i++)
            Container(
              width: 5,
              height: 5,
              margin: const EdgeInsets.only(left: 4),
              decoration: BoxDecoration(
                color: i == 0 ? _orange : AppColors.labelTertiary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ],
    );
  }
}

class _PerforatedDivider extends StatelessWidget {
  const _PerforatedDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        36,
        (i) => Expanded(
          child: Container(
            height: 1,
            color: i.isEven ? Colors.white24 : Colors.transparent,
          ),
        ),
      ),
    );
  }
}

class _SpecCol extends StatelessWidget {
  final String label;
  final String value;

  const _SpecCol(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: AppTypography.xs.copyWith(
              color: AppColors.labelTertiary,
              fontSize: 9,
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: AppTypography.xs.copyWith(
              color: AppColors.labelPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatusRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTypography.xs.copyWith(
                color: AppColors.labelSecondary,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: AppTypography.xs.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CustomPainters
// ─────────────────────────────────────────────────────────────────────────────

/// Marcas de registro (+) en las 4 esquinas del ticket
class _CornerTicksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _orange.withValues(alpha: 0.55)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    const margin = 14.0;
    const arm = 7.0;

    for (final dx in [margin, size.width - margin]) {
      for (final dy in [margin, size.height - margin]) {
        canvas.drawLine(
            Offset(dx - arm, dy), Offset(dx + arm, dy), paint);
        canvas.drawLine(
            Offset(dx, dy - arm), Offset(dx, dy + arm), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
