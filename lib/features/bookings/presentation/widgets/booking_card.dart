import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/maison_status_badge.dart';
import '../../domain/entities/booking.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;
  final VoidCallback onTap;

  const BookingCard({
    super.key,
    required this.booking,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.startTime,
                  style: const TextStyle(fontFamily: 'Georgia', fontSize: 18),
                ),
                MaisonStatusBadge(
                  text: _statusLabel(booking.status),
                  type: _badgeType(booking.status),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              booking.guestName,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 2),
            Text(
              '${booking.code} · ${booking.guestsCount} гостей · ${booking.tableLabel}',
              style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
            ),
            const SizedBox(height: 2),
            Text(
              booking.guestPhone,
              style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
            ),
          ],
        ),
      ),
    );
  }

  String _statusLabel(BookingStatus status) {
    switch (status) {
      case BookingStatus.confirmed:
        return 'Подтверждена';
      case BookingStatus.inHall:
        return 'В зале';
      case BookingStatus.pending:
        return 'Ожидает';
      case BookingStatus.cancelled:
        return 'Отменена';
    }
  }

  MaisonBadgeType _badgeType(BookingStatus status) {
    switch (status) {
      case BookingStatus.confirmed:
      case BookingStatus.inHall:
        return MaisonBadgeType.success;
      case BookingStatus.pending:
        return MaisonBadgeType.warning;
      case BookingStatus.cancelled:
        return MaisonBadgeType.danger;
    }
  }
}