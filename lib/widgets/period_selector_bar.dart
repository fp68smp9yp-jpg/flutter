import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';

class PeriodChipOption {
  final String id;
  final String label;

  const PeriodChipOption({required this.id, required this.label});
}

class PeriodSelectorBar extends StatelessWidget {
  final List<PeriodChipOption> options;
  final String selectedId;
  final ValueChanged<String> onSelect;
  final bool twoColumns;

  const PeriodSelectorBar({
    super.key,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    this.twoColumns = false,
  });

  @override
  Widget build(BuildContext context) {
    if (twoColumns) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: options.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 3.1,
        ),
        itemBuilder: (context, index) {
          final item = options[index];
          return _buildChip(item);
        },
      );
    }

    return Row(
      children: options.map((item) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: item == options.last ? 0 : 8,
            ),
            child: _buildChip(item),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChip(PeriodChipOption item) {
    final isSelected = item.id == selectedId;
    return InkWell(
      onTap: () => onSelect(item.id),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? MaisonColors.oliveGreen : MaisonColors.fieldFill,
          border: Border.all(
            color: isSelected
                ? MaisonColors.oliveGreen
                : MaisonColors.oliveGreen.withValues(alpha: 0.45),
          ),
        ),
        child: Text(
          item.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected ? Colors.white : MaisonColors.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}