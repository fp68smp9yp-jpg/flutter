import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_app_bar.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../../../core/widgets/maison_status_badge.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../widgets/booking_history_block.dart';

class BookingDetailPage extends StatefulWidget {
  final Booking booking;
  final BookingsRepository repository;
  final VoidCallback onEdit;

  const BookingDetailPage({
    super.key,
    required this.booking,
    required this.repository,
    required this.onEdit,
  });

  @override
  State<BookingDetailPage> createState() => _BookingDetailPageState();
}

class _BookingDetailPageState extends State<BookingDetailPage> {
  Future<void> _transferBooking() async {
    final timeCtrl = TextEditingController(text: widget.booking.timeRange);
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Перенести бронь', style: AppTypography.sectionTitle),
              const SizedBox(height: 12),
              TextField(
                controller: timeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Новое время (например: 20:00 — 22:00)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              MaisonButton(
                label: 'Сохранить',
                onPressed: () async {
                  await widget.repository.updateBooking(widget.booking.id, {
                    'time_range': timeCtrl.text.trim(),
                  });
                  if (sheetContext.mounted) {
                    Navigator.pop(sheetContext, true);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
    timeCtrl.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Бронирование перенесено')),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MaisonAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Бронь ${widget.booking.code}', style: AppTypography.pageTitle),
                MaisonStatusBadge(
                  text: widget.booking.status == BookingStatus.confirmed
                      ? 'Подтверждена'
                      : widget.booking.status == BookingStatus.inHall
                          ? 'В зале'
                          : widget.booking.status == BookingStatus.cancelled
                              ? 'Отменена'
                              : 'Ожидает',
                  type: widget.booking.status == BookingStatus.confirmed
                      ? MaisonBadgeType.success
                      : MaisonBadgeType.warning,
                ),
              ],
            ),
            const SizedBox(height: 12),
            MaisonButton(label: 'Редактировать', onPressed: widget.onEdit),
            const SizedBox(height: 16),
            Container(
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
                  Text(widget.booking.guestName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  if (widget.booking.previousVisits > 0)
                    Text(
                      'Предыдущих визитов: ${widget.booking.previousVisits}',
                      style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
                    ),
                  const Divider(height: 24, color: AppColors.border),
                  _row('Дата', widget.booking.date),
                  _row('Время', widget.booking.timeRange),
                  _row('Гостей', '${widget.booking.guestsCount}'),
                  _row('Стол', widget.booking.tableLabel),
                  _row('Зона', widget.booking.zone),
                  _row('Источник', widget.booking.source),
                  if (widget.booking.wishes.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, size: 16, color: AppColors.accentGold),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.booking.wishes,
                              style: const TextStyle(fontSize: 12, color: AppColors.darkText),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            BookingHistoryBlock(history: widget.booking.history),
            const SizedBox(height: 16),
            Container(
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
                  const Text('Контакт гостя', style: AppTypography.sectionTitle),
                  const SizedBox(height: 8),
                  Text(widget.booking.guestPhone, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  MaisonButton(
                    label: 'Позвонить гостю',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Звонок гостю: ${widget.booking.guestPhone}')),
                      );
                    },
                    variant: MaisonButtonVariant.dark,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Контакт доступен только сотрудникам, работающим с бронированием.',
                    style: TextStyle(fontSize: 11, color: AppColors.mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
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
                  const Text('Встреча гостя', style: AppTypography.sectionTitle),
                  const SizedBox(height: 12),
                  _row('Ожидается', 'через 30 мин'),
                  _row('Ответственный', 'Алина Орлова'),
                  const SizedBox(height: 14),
                  MaisonButton(
                    label: 'Гость пришёл',
                    onPressed: () async {
                      await widget.repository.markGuestArrived(widget.booking.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Гость отмечен как прибывший')),
                        );
                        Navigator.pop(context, true);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  MaisonButton(
                    label: 'Перенести бронь',
                    onPressed: _transferBooking,
                    variant: MaisonButtonVariant.dark,
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: TextButton(
                      onPressed: () async {
                        await widget.repository.cancelBooking(widget.booking.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Бронирование отменено')),
                          );
                          Navigator.pop(context, true);
                        }
                      },
                      child: const Text(
                        'Отменить бронирование',
                        style: TextStyle(color: AppColors.badgeDangerText),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
