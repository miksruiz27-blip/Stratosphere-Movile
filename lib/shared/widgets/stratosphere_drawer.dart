import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

class StratosphereDrawer extends StatelessWidget {
  final VoidCallback onClose;

  const StratosphereDrawer({super.key, required this.onClose});

  static const _items = [
    ('INICIO', true),
    ('MISIÓN', false),
    ('TECNOLOGÍA', false),
    ('EQUIPO', false),
    ('CONTACTO', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: onClose,
                child: const ColoredBox(color: Color(0x66000000)),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              bottom: 0,
              width: 280,
              child: Material(
                color: const Color(0xF00D0D14),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: GestureDetector(
                            onTap: onClose,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                '✕',
                                style: AppTypography.body.copyWith(
                                  color: AppColors.labelSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final item in _items)
                        _MenuItem(
                          label: item.$1,
                          isActive: item.$2,
                          onTap: () {
                            onClose();
                            context.go('/');
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _MenuItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.surfaceElevated : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            if (isActive) ...[
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.hudRed,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
            ] else
              const SizedBox(width: 16),
            Text(
              label,
              style: AppTypography.xs.copyWith(
                color: isActive ? AppColors.labelPrimary : AppColors.labelSecondary,
                letterSpacing: 2,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
