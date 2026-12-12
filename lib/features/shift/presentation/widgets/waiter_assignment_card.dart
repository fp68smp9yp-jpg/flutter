import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/maison_empty_state.dart';
import '../../domain/entities/shift_dashboard.dart';

class WaiterAssignmentCard extends StatelessWidget {
  final List<String> freeTables;
  final String nextSeating;
  final List<WaiterAssignment> assignments;

  const WaiterAssignmentCard({
    super.key,
    required this.freeTables,
    required this.nextSeating,
    required this.assignments,
  });

  @override
  Widget build(BuildContext context) {
    if (assignments.isEmpty && freeTables.isEmpty) {
      return const MaisonEmptyState(
        message: 'Данные о загрузке зала и официантах пусты.',
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Свободные столы', style: TextStyle(fontSize: 12, color: AppColors.mutedText)),
              Text(freeTables.join(' · '), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Ближайшая посадка', style: TextStyle(fontSize: 12, color: AppColors.mutedText)),
              Text(nextSeating, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const Divider(height: 20, color: AppColors.border),
          const Text('Распределение официантов', style: TextStyle(fontSize: 12, color: AppColors.mutedText)),
          const SizedBox(height: 10),
          ...assignments.map(
                (a) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(a.waiterName, style: const TextStyle(fontSize: 13)),
                  Text(a.tables.join(' · '), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}