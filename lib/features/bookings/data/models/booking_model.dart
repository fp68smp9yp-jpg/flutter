import '../../domain/entities/booking.dart';

class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.code,
    required super.guestName,
    required super.guestPhone,
    super.previousVisits,
    required super.date,
    required super.timeRange,
    required super.startTime,
    super.durationHours,
    required super.guestsCount,
    required super.tableId,
    required super.tableLabel,
    required super.zone,
    required super.source,
    required super.status,
    super.wishes,
    super.responsibleStaff,
    super.history,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      guestName: json['guest_name']?.toString() ?? '',
      guestPhone: json['guest_phone']?.toString() ?? '',
      previousVisits: (json['previous_visits'] as num?)?.toInt() ?? 0,
      date: json['date']?.toString() ?? '',
      timeRange: json['time_range']?.toString() ?? '',
      startTime: json['start_time']?.toString() ?? '',
      durationHours: (json['duration_hours'] as num?)?.toInt() ?? 2,
      guestsCount: (json['guests_count'] as num?)?.toInt() ?? 0,
      tableId: json['table_id']?.toString() ?? '',
      tableLabel: json['table_label']?.toString() ?? '',
      zone: json['zone']?.toString() ?? '',
      source: json['source']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      wishes: json['wishes']?.toString() ?? '',
      responsibleStaff: json['responsible_staff']?.toString() ?? '',
      history: (json['history'] as List<dynamic>? ?? [])
          .map((e) => BookingHistoryEntry(
        title: e['title']?.toString() ?? '',
        meta: e['meta']?.toString() ?? '',
      ))
          .toList(),
    );
  }

  static BookingStatus _parseStatus(String? status) {
    switch (status) {
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'in_hall':
        return BookingStatus.inHall;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }
}