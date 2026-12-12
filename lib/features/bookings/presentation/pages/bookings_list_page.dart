import 'package:flutter/material.dart';
import '../../../../core/config/api_endpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../../../core/widgets/maison_empty_state.dart';
import '../../../../core/widgets/maison_kpi_card.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../widgets/booking_card.dart';

class BookingsListPage extends StatefulWidget {
  final BookingsRepository repository;
  final VoidCallback onCreateTap;
  final ValueChanged<Booking> onOpenBooking;

  const BookingsListPage({
    super.key,
    required this.repository,
    required this.onCreateTap,
    required this.onOpenBooking,
  });

  @override
  State<BookingsListPage> createState() => _BookingsListPageState();
}

class _BookingsListPageState extends State<BookingsListPage> {
  BookingStatus? _selectedStatus;
  String _searchQuery = '';
  DateTime _selectedDate = DateTime.now();
  late Future<List<Booking>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = widget.repository.getBookings(
      date: '${_selectedDate.year.toString().padLeft(4, '0')}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}',
      status: _selectedStatus,
      query: _searchQuery,
    );
  }

  Future<void> _chooseDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
    if (selected != null && mounted) {
      setState(() {
        _selectedDate = selected;
        _load();
      });
    }
  }

  String get _dateLabel {
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря',
    ];
    return '${_selectedDate.day} ${months[_selectedDate.month - 1]} ${_selectedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Booking>>(
      future: _future,
      builder: (context, snapshot) {
        final bookings = snapshot.data ?? const <Booking>[];
        final backendReady = ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingsUrl);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Бронирования', style: AppTypography.pageTitle),
              const SizedBox(height: 4),
              const Text('Гости, время и детали каждого визита.', style: AppTypography.muted),
              const SizedBox(height: 14),
              MaisonButton(label: '+ Создать бронь', onPressed: widget.onCreateTap),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: MaisonKpiCard(
                      title: 'Бронирований сегодня',
                      value: backendReady ? '${bookings.length}' : '—',
                      subtitle: backendReady
                          ? (bookings.isEmpty ? 'Записей нет' : 'За выбранную дату')
                          : 'API не подключён',
                      isDark: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: MaisonKpiCard(
                      title: 'Ближайшая бронь',
                      value: bookings.isNotEmpty ? bookings.first.startTime : '—',
                      subtitle: bookings.isNotEmpty
                          ? '${bookings.first.guestName} · ${bookings.first.guestsCount} гост.'
                          : (backendReady ? 'Нет ближайшей брони' : 'Ожидает подключения API'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_dateLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  TextButton.icon(
                    onPressed: _chooseDate,
                    icon: const Icon(Icons.calendar_month_outlined, size: 16),
                    label: const Text('Календарь'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                onChanged: (v) {
                  _searchQuery = v;
                  setState(_load);
                },
                decoration: const InputDecoration(
                  hintText: 'Поиск по имени или телефону',
                  prefixIcon: Icon(Icons.search, size: 18),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Все'),
                    selected: _selectedStatus == null,
                    onSelected: (_) {
                      _selectedStatus = null;
                      setState(_load);
                    },
                  ),
                  ...BookingStatus.values.map(
                        (s) => ChoiceChip(
                      label: Text(_chipLabel(s)),
                      selected: _selectedStatus == s,
                      onSelected: (_) {
                        _selectedStatus = s;
                        setState(_load);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (bookings.isEmpty)
                const MaisonEmptyState(message: 'Бронирований пока нет.')
              else
                ...bookings.map(
                      (b) => BookingCard(
                    booking: b,
                    onTap: () => widget.onOpenBooking(b),
                  ),
                ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  String _chipLabel(BookingStatus status) {
    switch (status) {
      case BookingStatus.confirmed:
        return 'Подтверждены';
      case BookingStatus.inHall:
        return 'В зале';
      case BookingStatus.pending:
        return 'Ожидают';
      case BookingStatus.cancelled:
        return 'Отменены';
    }
  }
}
