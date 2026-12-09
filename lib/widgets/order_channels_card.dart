import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/overview_models.dart';

class OrderChannelsCard extends StatelessWidget {
  final String subtitle;
  final List<OrderChannelItem> channels;
  final bool showAmountsList;

  const OrderChannelsCard({
    super.key,
    required this.subtitle,
    required this.channels,
    this.showAmountsList = false,
  });

  @override
  Widget build(BuildContext context) {
    // Дополнительная защита на уровне виджета: «Доставка» не отображается.
    final visibleChannels =
    channels.where((c) => !c.isExcludedDelivery).toList();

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
            'Источники заказов',
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: MaisonColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          ...visibleChannels.map((ch) {
            final progress = (ch.percent / 100).clamp(0.0, 1.0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        ch.title,
                        style: const TextStyle(
                          fontSize: 14,
                          color: MaisonColors.textSecondary,
                        ),
                      ),
                      Text(
                        '${ch.ordersCount} заказов · ${ch.percent.toStringAsFixed(0)}%',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: MaisonColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      backgroundColor: MaisonColors.fieldFill,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        MaisonColors.goldAccent,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          if (showAmountsList && visibleChannels.isNotEmpty) ...[
            const Divider(height: 20, color: MaisonColors.borderLight),
            ...visibleChannels.map(
                  (ch) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ch.title,
                      style: const TextStyle(
                        fontSize: 14,
                        color: MaisonColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${ch.amount.toStringAsFixed(0)} сом',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: MaisonColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}