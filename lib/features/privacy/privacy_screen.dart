import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../shared/widgets/star_field.dart';
import '../../shared/widgets/grid_backdrop.dart';
import '../../shared/widgets/hud_app_bar.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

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
                HudAppBar(
                  onMenuTap: () => Navigator.of(context).maybePop(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'AVISO DE\nPRIVACIDAD',
                          style: AppTypography.h1,
                        ),
                        const SizedBox(height: 32),
                        _Section(
                          title: '1. Responsable del tratamiento',
                          body:
                              'Grupo Server / Kimal, con domicilio en Saltillo, Coahuila, México, es el responsable del tratamiento de tus datos personales.',
                        ),
                        _Section(
                          title: '2. Datos que recopilamos',
                          body:
                              'Correo electrónico y nombre para mostrar. No recopilamos datos sensibles, de geolocalización ni de menores de edad.',
                        ),
                        _Section(
                          title: '3. Finalidades',
                          body:
                              '• Emitir tu ticket holográfico coleccionable.\n• Enviarte el código de confirmación OTP.\n• Notificarte sobre el estado de tu ticket.',
                        ),
                        _Section(
                          title: '4. No comercializamos tus datos',
                          body:
                              'No vendemos, rentamos ni transferimos tus datos personales a terceros con fines comerciales. Solo los tratamos para las finalidades descritas.',
                        ),
                        _Section(
                          title: '5. Derechos ARCO',
                          body:
                              'Puedes ejercer tus derechos de Acceso, Rectificación, Cancelación u Oposición enviando un correo a:\n\nprivacidad@stratosphere.example.mx\n\nResponderemos en un plazo máximo de 20 días hábiles.',
                        ),
                        _Section(
                          title: '6. Contacto',
                          body:
                              'Para cualquier duda sobre este aviso o el tratamiento de tus datos:\n\nhola@stratosphere.example.mx',
                        ),
                        const SizedBox(height: 32),
                        Text(
                          'Última actualización: enero 2026',
                          style: AppTypography.xs
                              .copyWith(color: AppColors.labelTertiary),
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

class _Section extends StatelessWidget {
  final String title;
  final String body;

  const _Section({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.h2),
          const SizedBox(height: 8),
          Text(
            body,
            style: AppTypography.body
                .copyWith(color: AppColors.labelSecondary, height: 1.7),
          ),
        ],
      ),
    );
  }
}
