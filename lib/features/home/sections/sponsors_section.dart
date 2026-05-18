import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class SponsorsSection extends StatelessWidget {
  const SponsorsSection({super.key});

  static const _sponsors = [
    'Kimal',
    'Saltillo Tech',
    'ARN Cloud',
    'DevNorte',
    'CoahuilaLabs',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'LO HACEN POSIBLE',
          style: AppTypography.xs.copyWith(
            color: AppColors.labelTertiary,
            letterSpacing: 2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (int i = 0; i < _sponsors.length; i++) ...[
                if (i > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      '·',
                      style: AppTypography.body.copyWith(
                        color: AppColors.labelTertiary,
                      ),
                    ),
                  ),
                Text(
                  _sponsors[i],
                  style: AppTypography.small.copyWith(
                    color: AppColors.labelSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
