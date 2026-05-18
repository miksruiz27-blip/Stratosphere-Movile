import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class ScheduleSection extends StatelessWidget {
  const ScheduleSection({super.key});

  static const _items = [
    ('10:00', 'Ignición', 'Anfitriones'),
    ('10:45', 'Diseño de tickets\ncoleccionables', 'Por confirmar'),
    ('11:45', 'AWS Serverless en\nproducción', 'Por confirmar'),
    ('13:00', 'Pausa estratósfera', '—'),
    ('14:00', 'Rust en el edge', 'Por confirmar'),
    ('15:00', 'Demo Day', 'Comunidad'),
    ('16:30', 'Aterrizaje', 'Anfitriones'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'AGENDA',
          style: AppTypography.xs.copyWith(
            color: AppColors.labelTertiary,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text('Itinerario de ascenso', style: AppTypography.h1),
        const SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.hairline),
          ),
          child: Column(
            children: [
              for (int i = 0; i < _items.length; i++) ...[
                if (i > 0)
                  const Divider(height: 1, thickness: 1, color: AppColors.hairline),
                _ScheduleRow(
                  time: _items[i].$1,
                  title: _items[i].$2,
                  speaker: _items[i].$3,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  final String time;
  final String title;
  final String speaker;

  const _ScheduleRow({
    required this.time,
    required this.title,
    required this.speaker,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              time,
              style: AppTypography.xs.copyWith(
                color: AppColors.labelTertiary,
                fontFeatures: [const FontFeature.tabularFigures()],
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.small.copyWith(color: AppColors.labelPrimary),
                ),
                if (speaker != '—') ...[
                  const SizedBox(height: 2),
                  Text(
                    speaker,
                    style: AppTypography.xs.copyWith(color: AppColors.labelTertiary),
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
