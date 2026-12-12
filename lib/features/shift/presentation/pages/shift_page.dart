import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../../../core/widgets/maison_empty_state.dart';
import '../../../../core/widgets/maison_kpi_card.dart';
import '../../domain/entities/shift_dashboard.dart';
import '../../domain/repositories/shift_repository.dart';
import '../widgets/waiter_assignment_card.dart';

class ShiftPage extends StatefulWidget {
  final ShiftRepository repository;
  final VoidCallback onCreateBooking;
  final VoidCallback onCreateOrder;
  final VoidCallback onOpenFloorPlan;
  final VoidCallback onOpenBookings;

  const ShiftPage({
    super.key,
    required this.repository,
    required this.onCreateBooking,
    required this.onCreateOrder,
    required this.onOpenFloorPlan,
    required this.onOpenBookings,
  });

  @override
  State<ShiftPage> createState() => _ShiftPageState();
}

class _ShiftPageState extends State<ShiftPage> {
  late Future<ShiftDashboard> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.repository.getCurrentShift();
  }

  String get _todayLabel {
    final now = DateTime.now();
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря',
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ShiftDashboard>(
      future: _future,
      builder: (context, snapshot) {
        final data = snapshot.data ?? const ShiftDashboard();
        final hasData = data.hasData;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_todayLabel, style: const TextStyle(fontSize: 12, color: AppColors.mutedText)),
              const SizedBox(height: 4),
              Text(data.title.isEmpty ? 'Смена' : data.title, style: AppTypography.pageTitle),
              if (data.subtitle.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(data.subtitle, style: AppTypography.muted),
              ],
              const SizedBox(height: 14),
              MaisonButton(label: '+ Создать бронь', onPressed: widget.onCreateBooking),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.35,
                children: [
                  MaisonKpiCard(
                    title: 'Бронирования сегодня',
                    value: hasData ? '${data.bookingsToday}' : '—',
                    subtitle: hasData ? '${data.guestsToday} гостей' : '',
                    isDark: true,
                  ),
                  MaisonKpiCard(
                    title: 'Занято столов',
                    value: hasData ? '${data.occupiedTables} / ${data.totalTables}' : '—',
                    subtitle: hasData ? 'Столы по данным зала' : '',
                  ),
                  MaisonKpiCard(
                    title: 'Текущие заказы',
                    value: hasData ? '${data.activeOrders}' : '—',
                    subtitle: '',
                  ),
                  MaisonKpiCard(
                    title: 'Готовы к подаче',
                    value: hasData ? '${data.readyOrders}' : '—',
                    subtitle: '',
                  ),
                ],
              ),
              if (data.alertMessage.isNotEmpty) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.badgeSuccessBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 16, color: AppColors.badgeSuccessText),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          data.alertMessage,
                          style: const TextStyle(fontSize: 12, color: AppColors.badgeSuccessText),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
              const Text('Ближайшие бронирования', style: AppTypography.sectionTitle),
              const SizedBox(height: 4),
              Text('Сегодня · $_todayLabel', style: const TextStyle(fontSize: 12, color: AppColors.mutedText)),
              const SizedBox(height: 10),
              if (data.upcomingBookings.isEmpty)
                const MaisonEmptyState(message: 'Ближайших бронирований пока нет.')
              else
                ...data.upcomingBookings.map(_bookingCard),
              const SizedBox(height: 10),
              MaisonButton(
                label: 'Все бронирования',
                onPressed: widget.onOpenBookings,
                variant: MaisonButtonVariant.dark,
              ),
              const SizedBox(height: 20),
              const Text('Быстрые действия', style: AppTypography.sectionTitle),
              const SizedBox(height: 10),
              MaisonButton(label: '+ Создать бронь', onPressed: widget.onCreateBooking),
              const SizedBox(height: 8),
              MaisonButton(label: '+ Новый заказ', onPressed: widget.onCreateOrder, variant: MaisonButtonVariant.dark),
              const SizedBox(height: 8),
              MaisonButton(label: 'Открыть план зала', onPressed: widget.onOpenFloorPlan, variant: MaisonButtonVariant.dark),
              const SizedBox(height: 20),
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
                    const Text('Загрузка зала', style: AppTypography.sectionTitle),
                    const SizedBox(height: 6),
                    Text(
                      hasData ? '${data.totalTables} столов' : 'Данные зала появятся после подключения API.',
                      style: const TextStyle(fontSize: 12, color: AppColors.mutedText),
                    ),
                    if (data.freeTables.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text('Свободные столы: ${data.freeTables.join(', ')}', style: const TextStyle(fontSize: 13)),
                    ],
                    if (data.nextSeating.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text('Ближайшая посадка: ${data.nextSeating}', style: const TextStyle(fontSize: 13)),
                    ],
                    if (hasData && data.adminName.isNotEmpty) ...[
                      const Divider(height: 20),
                      _staffRow('Администратор', data.adminName),
                    ],
                    if (hasData && data.kitchenName.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _staffRow('Кухня', data.kitchenName),
                    ],
                    if (hasData && data.waitersInShift > 0) ...[
                      const SizedBox(height: 8),
                      _staffRow('Официанты в смене', '${data.waitersInShift}'),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (data.waiterAssignments.isEmpty)
                const MaisonEmptyState(message: 'Распределение официантов появится из данных смены.')
              else
                WaiterAssignmentCard(
                  freeTables: data.freeTables,
                  nextSeating: data.nextSeating,
                  assignments: data.waiterAssignments,
                ),
              if (snapshot.hasError) ...[
                const SizedBox(height: 8),
                const Text('Не удалось загрузить данные смены.', style: AppTypography.muted),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _bookingCard(ShiftBookingPreview booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(booking.time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              if (booking.guestName.isNotEmpty) Text(booking.guestName),
              if (booking.details.isNotEmpty) Text(booking.details, style: const TextStyle(fontSize: 11, color: AppColors.mutedText)),
            ],
          ),
          if (booking.status.isNotEmpty)
            Text(booking.status, style: const TextStyle(fontSize: 11, color: AppColors.badgeSuccessText)),
        ],
      ),
    );
  }

  Widget _staffRow(String label, String value) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.mutedText)),
          Text(value, style: const TextStyle(fontSize: 13)),
        ],
      );
}
