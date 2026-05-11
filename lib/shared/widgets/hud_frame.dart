import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

/// Wraps [child] with the mission-control HUD frame aesthetic:
/// • Subtle background fill
/// • 1px border in HUD Frame Soft color
/// • Decorative L-shaped corner brackets in HUD Red
class HudFrame extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const HudFrame({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _HudFramePainter(),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

class _HudFramePainter extends CustomPainter {
  static const _bracketSize = 12.0;
  static const _bracketStroke = 1.5;

  const _HudFramePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));

    // Background — rgba(255,255,255,0.02)
    canvas.drawRRect(rrect, Paint()..color = const Color(0x05FFFFFF));

    // Border
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = AppColors.hudFrameSoft
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    final bp = Paint()
      ..color = AppColors.hudRed
      ..strokeWidth = _bracketStroke
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(_bracketSize, 0)
        ..lineTo(0, 0)
        ..lineTo(0, _bracketSize),
      bp,
    );

    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - _bracketSize, 0)
        ..lineTo(size.width, 0)
        ..lineTo(size.width, _bracketSize),
      bp,
    );

    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - _bracketSize)
        ..lineTo(0, size.height)
        ..lineTo(_bracketSize, size.height),
      bp,
    );

    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - _bracketSize, size.height)
        ..lineTo(size.width, size.height)
        ..lineTo(size.width, size.height - _bracketSize),
      bp,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
