import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/booking.dart';

class BookingHistoryBlock extends StatelessWidget {
  final List<BookingHistoryEntry> history;

  const BookingHistoryBlock({super.key, required this.history});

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
          const Text('История бронирования', style: AppTypography.sectionTitle),
          const SizedBox(height: 12),
          if (history.isEmpty)
            const Text('История пока пуста', style: AppTypography.muted)
          else
            ...history.map(
                  (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 5, right: 10),
                      child: CircleAvatar(
                        radius: 3,
                        backgroundColor: AppColors.accentGold,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                          Text(item.meta, style: AppTypography.muted),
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
