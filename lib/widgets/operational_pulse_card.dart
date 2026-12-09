import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/overview_models.dart';

class OperationalPulseCard extends StatelessWidget {
  final OperationalPulseData pulse;

  const OperationalPulseCard({super.key, required this.pulse});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MaisonColors.cardSurface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: MaisonColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Операционный пульс',
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _PulseRow(label: 'Текущие заказы', value: '${pulse.activeOrders}'),
          const SizedBox(height: 10),
          _PulseRow(
            label: 'Занято столов',
            value: '${pulse.occupiedTables} из ${pulse.totalTables}',
          ),
          const SizedBox(height: 10),
          _PulseRow(
            label: 'Ближайшая бронь',
            value: pulse.nextReservationText,
          ),
          if (pulse.statusNote.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: MaisonColors.infoBannerBg,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 18,
                    color: MaisonColors.textSecondary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      pulse.statusNote,
                      style: const TextStyle(
                        fontSize: 13,
                        color: MaisonColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PulseRow extends StatelessWidget {
  final String label;
  final String value;

  const _PulseRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: MaisonColors.textSecondary),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: MaisonColors.textPrimary,
          ),
        ),
      ],
    );
  }
}