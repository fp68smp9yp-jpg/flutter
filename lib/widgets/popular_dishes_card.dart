import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/overview_models.dart';

class PopularDishesCard extends StatelessWidget {
  final List<PopularDishItem> dishes;

  const PopularDishesCard({super.key, required this.dishes});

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
            'Популярные блюда',
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'По количеству проданных порций',
            style: TextStyle(fontSize: 13, color: MaisonColors.textSecondary),
          ),
          const SizedBox(height: 16),
          ...dishes.map(
                (dish) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 44,
                    decoration: BoxDecoration(
                      color: MaisonColors.fieldFill,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: dish.imageUrl != null && dish.imageUrl!.isNotEmpty
                        ? Image.network(dish.imageUrl!, fit: BoxFit.cover)
                        : const Icon(
                      Icons.restaurant_menu,
                      color: MaisonColors.textSecondary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dish.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: MaisonColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${dish.price.toStringAsFixed(0)} сом · ${dish.portionsSold} порций',
                          style: const TextStyle(
                            fontSize: 13,
                            color: MaisonColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}