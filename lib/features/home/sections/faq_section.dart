import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  static const _faqs = [
    (
      '¿Qué es Stratosphere?',
      'Una experiencia simbólica de comunidad: emitimos tickets coleccionables holográficos firmados criptográficamente. No es un viaje real al espacio ni una rifa: es un objeto digital coleccionable.',
    ),
    (
      '¿Cuánto cuesta?',
      'El registro es completamente gratuito durante la ventana de lanzamiento.',
    ),
    (
      '¿Cuándo abre y cierra la ventana?',
      'La ventana de registro está abierta por tiempo limitado. Consulta el countdown en la página principal.',
    ),
    (
      '¿Qué obtengo con mi ticket?',
      'Un ticket holográfico coleccionable digital con tu nombre, número serial único y QR verificable.',
    ),
    (
      '¿Cómo se manejan mis datos personales?',
      'Grupo Server / Kimal trata tu correo y nombre únicamente para emitir tu ticket. Puedes ejercer derechos ARCO en privacidad@stratosphere.example.mx',
    ),
    (
      '¿Cómo contacto al equipo?',
      'Escríbenos a hola@stratosphere.example.mx',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A1628),
            Color(0xFF060C1A),
            Color(0xFF0A0A0C),
          ],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'PREGUNTAS FRECUENTES',
            style: AppTypography.xs.copyWith(
              color: AppColors.labelTertiary,
              letterSpacing: 2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Antes de despegar',
            style: AppTypography.h1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.hairline),
            ),
            child: Column(
              children: [
                for (int i = 0; i < _faqs.length; i++) ...[
                  if (i > 0)
                    const Divider(height: 1, thickness: 1, color: AppColors.hairline),
                  Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding:
                          const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      childrenPadding:
                          const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      title: Text(
                        _faqs[i].$1,
                        style: AppTypography.small.copyWith(
                          color: AppColors.labelPrimary,
                        ),
                      ),
                      iconColor: AppColors.labelSecondary,
                      collapsedIconColor: AppColors.labelTertiary,
                      children: [
                        Text(
                          _faqs[i].$2,
                          style: AppTypography.small.copyWith(
                            color: AppColors.labelSecondary,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
