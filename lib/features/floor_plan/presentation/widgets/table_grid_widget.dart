import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/maison_empty_state.dart';
import '../../domain/entities/dining_table.dart';

class TableGridWidget extends StatelessWidget {
  final List<DiningTable> tables;
  final DiningTable? selectedTable;
  final ValueChanged<DiningTable> onSelect;

  const TableGridWidget({
    super.key,
    required this.tables,
    required this.selectedTable,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (tables.isEmpty) {
      return const MaisonEmptyState(message: 'Схема столов пуста.');
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Text('СЦЕНА', style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: AppColors.mutedText)),
          const Divider(color: AppColors.accentGold, thickness: 1.5),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tables.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (_, i) {
              final table = tables[i];
              final isSelected = selectedTable?.id == table.id;
              Color bg;
              Color fg;

              switch (table.status) {
                case TableStatus.occupied:
                  bg = AppColors.tableOccupied;
                  fg = Colors.white;
                  break;
                case TableStatus.reserved:
                  bg = AppColors.tableReserved;
                  fg = AppColors.darkText;
                  break;
                case TableStatus.free:
                  bg = AppColors.tableFree;
                  fg = AppColors.darkText;
                  break;
              }

              return InkWell(
                onTap: () => onSelect(table),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.accentGold : AppColors.border,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        table.number,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: fg),
                      ),
                      Text(
                        '${table.seats} места',
                        style: TextStyle(fontSize: 11, color: fg.withOpacity(0.75)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('↑ ВХОД', style: TextStyle(fontSize: 10, color: AppColors.mutedText)),
              Text('СЕРВИС →', style: TextStyle(fontSize: 10, color: AppColors.mutedText)),
            ],
          ),
        ],
      ),
    );
  }
}