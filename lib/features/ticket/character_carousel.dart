import 'dart:math' show pi, cos, sin;
import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

const _orange = Color(0xFFF97316);

// ─────────────────────────────────────────────────────────────────────────────
// Datos de los personajes
// ─────────────────────────────────────────────────────────────────────────────

class _CharDef {
  final String name;
  final String title;
  final Color accent;
  const _CharDef(this.name, this.title, this.accent);
}

const _kGold = Color(0xFFFFD700);

const _chars = [
  _CharDef('ASTRONAUTA', 'EXPLORADOR CLÁSICO', _orange),
  _CharDef('ALIENÍGENA', 'EXPLORADOR GALÁCTICO', Color(0xFF22C55E)),
  _CharDef('INGENIERO', 'ING. DE SISTEMAS', Color(0xFF06B6D4)),
  _CharDef('PILOTO', 'PILOTO ESPACIAL', Color(0xFFF59E0B)),
  _CharDef('COMANDANTE', 'ANDROIDE CIBERNÉTICO', Color(0xFFA855F7)),
  _CharDef('ESTELAR ★', 'ESTATUS GOLD', _kGold), // índice 5 — bloqueado hasta ganar
];

// ─────────────────────────────────────────────────────────────────────────────
// Widget principal
// ─────────────────────────────────────────────────────────────────────────────

class CharacterCarousel extends StatefulWidget {
  final int initialIndex;
  final ValueChanged<int> onChanged;
  final bool isGoldUnlocked;

  const CharacterCarousel({
    super.key,
    this.initialIndex = 0,
    required this.onChanged,
    this.isGoldUnlocked = false,
  });

  @override
  State<CharacterCarousel> createState() => _CharacterCarouselState();
}

class _CharacterCarouselState extends State<CharacterCarousel> {
  late final PageController _ctrl;
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = PageController(
      viewportFraction: 0.40,
      initialPage: widget.initialIndex,
    );
    _page = widget.initialIndex.toDouble();
    _ctrl.addListener(() {
      if (mounted) setState(() => _page = _ctrl.page ?? _page);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  int get _selected => _page.round().clamp(0, _chars.length - 1);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _ctrl,
            itemCount: _chars.length,
            onPageChanged: (i) {
              HapticFeedback.selectionClick();
              setState(() {});
              widget.onChanged(i);
            },
            itemBuilder: (ctx, index) {
              final diff = (_page - index).abs().clamp(0.0, 1.0);
              final scale = lerpDouble(1.0, 0.68, diff)!;
              final opacity = lerpDouble(1.0, 0.42, diff)!;
              final isCenter = index == _selected;
              final isGoldChar = index == _chars.length - 1;
              final isLocked = isGoldChar && !widget.isGoldUnlocked;

              return Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      _CharacterBubble(
                        charIndex: index,
                        isActive: isCenter && !isLocked,
                        accent: _chars[index].accent,
                      ),
                      if (isLocked)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withValues(alpha: 0.72),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.lock_outline, color: _kGold, size: 22),
                                SizedBox(height: 4),
                                Text(
                                  'GOLD',
                                  style: TextStyle(
                                    color: _kGold,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        // Nombre del personaje seleccionado
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Builder(
            key: ValueKey(_selected),
            builder: (ctx) {
              final isLocked =
                  _selected == _chars.length - 1 && !widget.isGoldUnlocked;
              return Column(
                children: [
                  Text(
                    isLocked ? 'BLOQUEADO' : _chars[_selected].name,
                    style: AppTypography.xs.copyWith(
                      color: isLocked
                          ? AppColors.labelTertiary
                          : _chars[_selected].accent,
                      letterSpacing: 2.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isLocked
                        ? 'Juega Asteroid Dodge para desbloquear'
                        : _chars[_selected].title,
                    style: AppTypography.xs.copyWith(
                      color: AppColors.labelTertiary,
                      letterSpacing: isLocked ? 0.5 : 1,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Dots indicadores
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_chars.length, (i) {
            final active = i == _selected;
            return GestureDetector(
              onTap: () => _ctrl.animateToPage(
                i,
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeInOut,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                width: active ? 22 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: active ? _chars[i].accent : AppColors.labelTertiary,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Burbuja de personaje (CustomPaint en círculo con glow)
// ─────────────────────────────────────────────────────────────────────────────

class _CharacterBubble extends StatelessWidget {
  final int charIndex;
  final bool isActive;
  final Color accent;

  const _CharacterBubble({
    required this.charIndex,
    required this.isActive,
    required this.accent,
  });

  static final _painters = <CustomPainter>[
    _AstronautCharPainter(),
    _AlienCharPainter(),
    _EngineerCharPainter(),
    _PilotCharPainter(),
    _CommanderCharPainter(),
    _GoldCharPainter(),
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 130,
        height: 130,
        decoration: isActive
            ? BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.55),
                    blurRadius: 28,
                    spreadRadius: 6,
                  ),
                ],
              )
            : null,
        child: CustomPaint(
          size: const Size(130, 130),
          painter: _painters[charIndex],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 1 — Astronauta clásico (naranja)
// ─────────────────────────────────────────────────────────────────────────────

class _AstronautCharPainter extends CustomPainter {
  const _AstronautCharPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    // Aura de fondo
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF7C3AED),
          const Color(0xFFDB2777),
          Colors.transparent,
        ], stops: const [
          0.0,
          0.45,
          1.0
        ]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    final stroke = Paint()
      ..color = _orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    // Anillo exterior naranja
    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = _orange.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Casco
    final helmR = r * 0.3;
    canvas.drawCircle(center, helmR, Paint()..color = const Color(0xFF0D0D1A));
    canvas.drawCircle(center, helmR, stroke);

    // Visor
    final vRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: helmR * 1.1, height: helmR * 0.7),
      const Radius.circular(6),
    );
    canvas.drawRRect(
        vRect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            colors: [const Color(0xFF1E293B), const Color(0xFF0F172A)],
          ).createShader(vRect.outerRect));
    canvas.drawRRect(
        vRect,
        Paint()
          ..color = _orange.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8);

    // Collar
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx, cy + helmR), width: helmR * 1.6, height: helmR * 0.4),
      pi,
      pi,
      false,
      Paint()
        ..color = _orange.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 2 — Alien explorador (verde)
// ─────────────────────────────────────────────────────────────────────────────

class _AlienCharPainter extends CustomPainter {
  const _AlienCharPainter();
  static const _green = Color(0xFF22C55E);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    // Aura de fondo verde
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF166534),
          const Color(0xFF052E16),
          Colors.transparent,
        ], stops: const [
          0.0,
          0.55,
          1.0
        ]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    // Anillo exterior
    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = _green.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final stroke = Paint()
      ..color = _green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    // Cabeza oval grande
    final headRect = Rect.fromCenter(center: Offset(cx, cy - 4), width: r * 0.88, height: r * 1.0);
    canvas.drawOval(headRect, Paint()..color = const Color(0xFF052E16));
    canvas.drawOval(headRect, stroke);

    // Antena izquierda
    canvas.drawLine(Offset(cx - 12, cy - r * 0.48), Offset(cx - 18, cy - r * 0.72), stroke);
    canvas.drawCircle(Offset(cx - 18, cy - r * 0.73), 3, Paint()..color = _green);

    // Antena derecha
    canvas.drawLine(Offset(cx + 12, cy - r * 0.48), Offset(cx + 18, cy - r * 0.72), stroke);
    canvas.drawCircle(Offset(cx + 18, cy - r * 0.73), 3, Paint()..color = _green);

    // Ojo izquierdo (almendrado)
    final leftEyePath = Path()
      ..moveTo(cx - 18, cy - 8)
      ..quadraticBezierTo(cx - 12, cy - 18, cx - 6, cy - 8)
      ..quadraticBezierTo(cx - 12, cy + 2, cx - 18, cy - 8)
      ..close();
    canvas.drawPath(leftEyePath, Paint()..color = const Color(0xFF022C22));
    canvas.drawPath(leftEyePath, stroke);
    canvas.drawCircle(Offset(cx - 12, cy - 8), 3, Paint()..color = _green);
    canvas.drawCircle(
        Offset(cx - 12, cy - 8),
        3,
        Paint()
          ..color = _green.withValues(alpha: 0.4)
          ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 4));

    // Ojo derecho
    final rightEyePath = Path()
      ..moveTo(cx + 6, cy - 8)
      ..quadraticBezierTo(cx + 12, cy - 18, cx + 18, cy - 8)
      ..quadraticBezierTo(cx + 12, cy + 2, cx + 6, cy - 8)
      ..close();
    canvas.drawPath(rightEyePath, Paint()..color = const Color(0xFF022C22));
    canvas.drawPath(rightEyePath, stroke);
    canvas.drawCircle(Offset(cx + 12, cy - 8), 3, Paint()..color = _green);

    // Cuello / traje
    canvas.drawLine(Offset(cx - 8, cy + r * 0.46), Offset(cx - 12, cy + r * 0.58), stroke);
    canvas.drawLine(Offset(cx + 8, cy + r * 0.46), Offset(cx + 12, cy + r * 0.58), stroke);
    canvas.drawLine(Offset(cx - 12, cy + r * 0.58), Offset(cx + 12, cy + r * 0.58), stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 3 — Ingeniero de sistemas (cyan)
// ─────────────────────────────────────────────────────────────────────────────

class _EngineerCharPainter extends CustomPainter {
  const _EngineerCharPainter();
  static const _cyan = Color(0xFF06B6D4);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    // Aura cyan
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF164E63),
          const Color(0xFF082F49),
          Colors.transparent,
        ], stops: const [0.0, 0.5, 1.0]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = _cyan.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final stroke = Paint()
      ..color = _cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.square;

    // Casco rectangular con esquinas redondeadas
    final helmRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, cy - 4), width: r * 0.90, height: r * 0.88),
      const Radius.circular(6),
    );
    canvas.drawRRect(helmRect, Paint()..color = const Color(0xFF0A1520));
    canvas.drawRRect(helmRect, stroke);

    // Pantalla HUD interna (visor)
    final hudRect = Rect.fromCenter(center: Offset(cx, cy - 4), width: r * 0.60, height: r * 0.45);
    canvas.drawRect(
        hudRect,
        Paint()
          ..color = _cyan.withValues(alpha: 0.08)
          ..style = PaintingStyle.fill);
    canvas.drawRect(
        hudRect,
        Paint()
          ..color = _cyan.withValues(alpha: 0.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8);

    // Líneas HUD dentro del visor
    for (int i = 1; i < 3; i++) {
      final y = hudRect.top + hudRect.height * i / 3;
      canvas.drawLine(Offset(hudRect.left + 2, y), Offset(hudRect.right - 2, y),
          Paint()..color = _cyan.withValues(alpha: 0.3)..strokeWidth = 0.6);
    }
    // Punto de referencia HUD (centro)
    canvas.drawCircle(
        Offset(cx, cy - 4), 3,
        Paint()
          ..color = _cyan
          ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 3));
    canvas.drawCircle(Offset(cx, cy - 4), 1.5, Paint()..color = _cyan);

    // Líneas de circuito en el casco
    canvas.drawLine(Offset(cx - r * 0.44, cy - 8), Offset(cx - r * 0.44, cy - 20), stroke..strokeWidth = 0.8);
    canvas.drawLine(Offset(cx - r * 0.44, cy - 20), Offset(cx - r * 0.30, cy - 20), stroke);
    canvas.drawLine(Offset(cx + r * 0.44, cy - 8), Offset(cx + r * 0.44, cy - 20), stroke);
    canvas.drawLine(Offset(cx + r * 0.44, cy - 20), Offset(cx + r * 0.30, cy - 20), stroke);

    // Cuello
    final neckPaint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset(cx - 8, cy + r * 0.40), Offset(cx - 8, cy + r * 0.52), neckPaint);
    canvas.drawLine(Offset(cx + 8, cy + r * 0.40), Offset(cx + 8, cy + r * 0.52), neckPaint);
    canvas.drawLine(Offset(cx - 8, cy + r * 0.52), Offset(cx + 8, cy + r * 0.52), neckPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 4 — Piloto espacial (ámbar/naranja)
// ─────────────────────────────────────────────────────────────────────────────

class _PilotCharPainter extends CustomPainter {
  const _PilotCharPainter();
  static const _amber = Color(0xFFF59E0B);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    // Aura ámbar
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF78350F),
          const Color(0xFF451A03),
          Colors.transparent,
        ], stops: const [0.0, 0.5, 1.0]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = _amber.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Casco ancho redondeado (traje misión)
    final helmR = r * 0.36;
    canvas.drawCircle(center, helmR, Paint()..color = const Color(0xFF1A0F00));
    canvas.drawCircle(
        center,
        helmR,
        Paint()
          ..color = _amber
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0);

    // Doble anillo del casco
    canvas.drawCircle(
        center,
        helmR - 5,
        Paint()
          ..color = _amber.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0);

    // Visor reflectivo (gradiente ámbar)
    final visorRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: helmR * 1.15, height: helmR * 0.70),
      const Radius.circular(20),
    );
    canvas.drawRRect(
        visorRect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _amber.withValues(alpha: 0.6),
              const Color(0xFF92400E).withValues(alpha: 0.8),
            ],
          ).createShader(visorRect.outerRect));
    canvas.drawRRect(
        visorRect,
        Paint()
          ..color = _amber.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0);

    // Reflejo superior en visor
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - helmR * 0.38, cy - helmR * 0.27, helmR * 0.45, helmR * 0.14),
        const Radius.circular(4),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.25),
    );

    // Hombros del traje naranja
    final shoulderPaint = Paint()
      ..color = _amber.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx - helmR - 4, cy + helmR - 2), Offset(cx - helmR * 0.5, cy + helmR + 4), shoulderPaint);
    canvas.drawLine(Offset(cx + helmR + 4, cy + helmR - 2), Offset(cx + helmR * 0.5, cy + helmR + 4), shoulderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 5 — Comandante robótico (púrpura)
// ─────────────────────────────────────────────────────────────────────────────

class _CommanderCharPainter extends CustomPainter {
  const _CommanderCharPainter();
  static const _purple = Color(0xFFA855F7);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    // Aura púrpura
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF4C1D95),
          const Color(0xFF2E1065),
          Colors.transparent,
        ], stops: const [0.0, 0.5, 1.0]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = _purple.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final stroke = Paint()
      ..color = _purple
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    // Cabeza octagonal (androide)
    final headPath = Path();
    const headR = 0.36;
    const sides = 8;
    for (int i = 0; i < sides; i++) {
      final angle = (2 * pi * i / sides) - pi / sides;
      final x = cx + r * headR * cos(angle);
      final y = (cy - 4) + r * headR * sin(angle);
      if (i == 0) headPath.moveTo(x, y); else headPath.lineTo(x, y);
    }
    headPath.close();
    canvas.drawPath(headPath, Paint()..color = const Color(0xFF120820));
    canvas.drawPath(headPath, stroke);

    // Ojos rectangulares LED
    final eyePaint = Paint()..color = _purple;
    final eyeGlow = Paint()
      ..color = _purple.withValues(alpha: 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 5);

    // Ojo izquierdo
    final leftEye = Rect.fromCenter(center: Offset(cx - 10, cy - 4), width: 12, height: 5);
    canvas.drawRect(leftEye, eyeGlow);
    canvas.drawRect(leftEye, eyePaint);
    // División interna del ojo
    for (int i = 1; i < 3; i++) {
      canvas.drawLine(
        Offset(leftEye.left + leftEye.width * i / 3, leftEye.top),
        Offset(leftEye.left + leftEye.width * i / 3, leftEye.bottom),
        Paint()..color = const Color(0xFF120820)..strokeWidth = 0.8,
      );
    }

    // Ojo derecho
    final rightEye = Rect.fromCenter(center: Offset(cx + 10, cy - 4), width: 12, height: 5);
    canvas.drawRect(rightEye, eyeGlow);
    canvas.drawRect(rightEye, eyePaint);
    for (int i = 1; i < 3; i++) {
      canvas.drawLine(
        Offset(rightEye.left + rightEye.width * i / 3, rightEye.top),
        Offset(rightEye.left + rightEye.width * i / 3, rightEye.bottom),
        Paint()..color = const Color(0xFF120820)..strokeWidth = 0.8,
      );
    }

    // Línea de boca / procesador
    canvas.drawLine(
      Offset(cx - 10, cy + 8),
      Offset(cx + 10, cy + 8),
      Paint()..color = _purple.withValues(alpha: 0.6)..strokeWidth = 1.0,
    );
    for (int i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(cx - 8 + i * 4.0, cy + 7),
        Offset(cx - 8 + i * 4.0, cy + 9),
        Paint()..color = _purple..strokeWidth = 0.8,
      );
    }

    // Antenas laterales (androide)
    canvas.drawLine(Offset(cx - r * headR + 2, cy - 12), Offset(cx - r * headR - 6, cy - 20), stroke);
    canvas.drawLine(Offset(cx + r * headR - 2, cy - 12), Offset(cx + r * headR + 6, cy - 20), stroke);
    canvas.drawCircle(Offset(cx - r * headR - 6, cy - 20), 2.5, eyePaint);
    canvas.drawCircle(Offset(cx + r * headR + 6, cy - 20), 2.5, eyePaint);

    // Cuello cilíndrico
    canvas.drawRect(
      Rect.fromCenter(center: Offset(cx, cy + r * headR + 4), width: 12, height: 8),
      Paint()
        ..color = _purple.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Painter 6 — Astronauta Estelar GOLD (desbloqueado)
// ─────────────────────────────────────────────────────────────────────────────

class _GoldCharPainter extends CustomPainter {
  const _GoldCharPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final center = Offset(cx, cy);
    final r = size.width / 2;

    const gold = Color(0xFFFFD700);
    const goldDim = Color(0xFFB8860B);

    // Aura dorada
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF4A3800),
          const Color(0xFF1A1200),
          Colors.transparent,
        ], stops: const [
          0.0,
          0.55,
          1.0
        ]).createShader(Rect.fromCircle(center: center, radius: r)),
    );

    // Anillo exterior dorado con glow
    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = gold.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 6),
    );
    canvas.drawCircle(
      center,
      r - 4,
      Paint()
        ..color = gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Corona de 5 puntas encima del casco
    final crownCx = cx;
    final crownCy = cy - r * 0.72;
    const crownPoints = 5;
    final crownPath = Path();
    for (int i = 0; i < crownPoints * 2; i++) {
      final angle = pi * i / crownPoints - pi / 2;
      final dist = i.isEven ? 10.0 : 5.5;
      final px = crownCx + dist * cos(angle);
      final py = crownCy + dist * sin(angle);
      i == 0 ? crownPath.moveTo(px, py) : crownPath.lineTo(px, py);
    }
    crownPath.close();
    canvas.drawPath(
      crownPath,
      Paint()
        ..shader = const LinearGradient(
          colors: [gold, Color(0xFFFFF8DC), goldDim],
        ).createShader(Rect.fromCenter(
          center: Offset(crownCx, crownCy),
          width: 22,
          height: 18,
        )),
    );
    canvas.drawPath(
      crownPath,
      Paint()
        ..color = gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );

    // Casco dorado
    final helmR = r * 0.30;
    canvas.drawCircle(center, helmR, Paint()..color = const Color(0xFF1A1000));
    canvas.drawCircle(
      center,
      helmR,
      Paint()
        ..color = gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // Visor reflectivo dorado
    final vRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
          center: center, width: helmR * 1.12, height: helmR * 0.68),
      const Radius.circular(6),
    );
    canvas.drawRRect(
      vRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFD700), Color(0xFF92400E)],
        ).createShader(vRect.outerRect),
    );
    canvas.drawRRect(
      vRect,
      Paint()
        ..color = gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    // Reflejo en visor
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - helmR * 0.35, cy - helmR * 0.24,
            helmR * 0.40, helmR * 0.12),
        const Radius.circular(3),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.40),
    );

    // Punto de luz en el visor
    canvas.drawCircle(
      center,
      2.0,
      Paint()
        ..color = gold.withValues(alpha: 0.9)
        ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 4),
    );
    canvas.drawCircle(center, 1.5, Paint()..color = Colors.white);

    // Collar dorado
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx, cy + helmR),
        width: helmR * 1.7,
        height: helmR * 0.4,
      ),
      pi,
      pi,
      false,
      Paint()
        ..color = gold.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
