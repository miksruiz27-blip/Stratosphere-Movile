import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          // Logo
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Color(0xFFA855F7),
                      Color(0xFF6366F1),
                      Color(0xFF1D4ED8),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Stratosphere',
                style: AppTypography.body.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Tickets coleccionables holográficos.\nGrupo Server / Kimal · Saltillo, México · 2026',
            style: AppTypography.xs.copyWith(color: AppColors.labelTertiary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              GestureDetector(
                onTap: () => context.go('/privacy'),
                child: Text(
                  'Aviso de privacidad',
                  style: AppTypography.small.copyWith(
                    color: AppColors.labelSecondary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.labelSecondary,
                  ),
                ),
              ),
              Text(
                '·',
                style: AppTypography.small.copyWith(color: AppColors.labelTertiary),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Contacto',
                  style: AppTypography.small.copyWith(
                    color: AppColors.labelSecondary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.labelSecondary,
                  ),
                ),
              ),
              Text(
                '·',
                style: AppTypography.small.copyWith(color: AppColors.labelTertiary),
              ),
              GestureDetector(
                onTap: () => context.go('/privacy'),
                child: Text(
                  'Derechos ARCO',
                  style: AppTypography.small.copyWith(
                    color: AppColors.labelSecondary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.labelSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
