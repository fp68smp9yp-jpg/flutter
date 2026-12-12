import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../domain/entities/dining_table.dart';

class TableInspectorCard extends StatelessWidget {
  final DiningTable table;
  final VoidCallback? onOpenBooking;

  const TableInspectorCard({
    super.key,
    required this.table,
    this.onOpenBooking,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Стол ${table.number}', style: AppTypography.sectionTitle),
          const SizedBox(height: 10),
          _row('Вместимость', '${table.seats} гостей'),
          _row('Расположение', table.location),
          if (table.guestName != null && table.guestName!.isNotEmpty)
            _row('Гость', table.guestName!),
          if (table.timeRange != null && table.timeRange!.isNotEmpty)
            _row('Время', table.timeRange!),
          if (table.note != null && table.note!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(table.note!, style: AppTypography.muted),
          ],
          if (onOpenBooking != null) ...[
            const SizedBox(height: 14),
            MaisonButton(
              label: 'Открыть бронь',
              onPressed: onOpenBooking,
              variant: MaisonButtonVariant.dark,
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.muted),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}