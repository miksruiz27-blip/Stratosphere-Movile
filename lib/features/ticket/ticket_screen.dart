import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../shared/widgets/hud_frame.dart';
import '../../shared/widgets/star_field.dart';
import '../../shared/widgets/grid_backdrop.dart';
import '../register/register_form.dart';

class TicketScreen extends ConsumerWidget {
  final String ticketId;

  const TicketScreen({super.key, required this.ticketId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticket = ref.watch(currentTicketProvider);

    if (ticket == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.hudRed),
        ),
      );
    }

    final number = '#${ticket.ticketNumber.toString().padLeft(5, '0')}';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const StarField(),
          const GridBackdrop(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'BOARDING PASS',
                    style: AppTypography.xs.copyWith(
                      color: AppColors.hudRed,
                      letterSpacing: 4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'PROYECTO ESTRATÓSFERA',
                    style: AppTypography.h2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  HudFrame(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        // Ticket number
                        Text(number, style: AppTypography.countdown),
                        const SizedBox(height: 12),
                        // Display name
                        Text(
                          ticket.displayName.toUpperCase(),
                          style: AppTypography.h2,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ticket.email,
                          style: AppTypography.small.copyWith(
                            color: AppColors.labelSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 28),
                        // QR code
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: QrImageView(
                            data: ticket.ticketId,
                            size: 180,
                            backgroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          ticket.ticketId,
                          style: AppTypography.xs.copyWith(
                            color: AppColors.labelTertiary,
                            letterSpacing: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: ticket.ticketId),
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('ID copiado al portapapeles'),
                            ),
                          );
                        }
                      },
                      child: Text(
                        'COMPARTIR TICKET',
                        style: AppTypography.xs.copyWith(
                          letterSpacing: 1.5,
                          color: AppColors.labelPrimary,
                        ),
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
    );
  }
}
