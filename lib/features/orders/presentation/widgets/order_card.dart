import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_status_badge.dart';
import '../../domain/entities/order.dart';

class OrderCard extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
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
                Text(
                  '${order.number} · ${order.targetLabel}',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                Text(order.openedAt, style: AppTypography.muted),
              ],
            ),
            const SizedBox(height: 6),
            MaisonStatusBadge(text: _statusText(order.status), type: _badgeType(order.status)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${order.dishesCount} блюд · ${order.elapsedMinutes} мин', style: AppTypography.muted),
                Text(
                  '${order.totalAmount} ${order.currency}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text('Открыть заказ →', style: AppTypography.muted),
          ],
        ),
      ),
    );
  }

  String _statusText(OrderStatus s) {
    switch (s) {
      case OrderStatus.newOrder:
        return 'Новый';
      case OrderStatus.cooking:
        return 'Готовится';
      case OrderStatus.ready:
        return 'Готов к подаче';
      case OrderStatus.completed:
        return 'Завершён';
    }
  }

  MaisonBadgeType _badgeType(OrderStatus s) {
    switch (s) {
      case OrderStatus.newOrder:
        return MaisonBadgeType.warning;
      case OrderStatus.cooking:
      case OrderStatus.ready:
        return MaisonBadgeType.success;
      case OrderStatus.completed:
        return MaisonBadgeType.neutral;
    }
  }
}