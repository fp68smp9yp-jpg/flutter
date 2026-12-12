import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_status_badge.dart';
import '../../domain/entities/order.dart';

class OrderDishTile extends StatelessWidget {
  final OrderDish dish;
  final String currency;

  const OrderDishTile({
    super.key,
    required this.dish,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dish.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    Text('${dish.quantity} × ${dish.unitPrice} $currency', style: AppTypography.muted),
                  ],
                ),
              ),
              if (dish.statusLabel.isNotEmpty)
                MaisonStatusBadge(text: dish.statusLabel, type: MaisonBadgeType.success),
            ],
          ),
          const SizedBox(height: 8),
          Text('Сумма позиции: ${dish.totalPrice} $currency', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          if (dish.note.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(dish.note, style: AppTypography.muted),
          ],
        ],
      ),
    );
  }
}