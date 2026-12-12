import '../../domain/entities/dining_table.dart';

class DiningTableModel extends DiningTable {
  const DiningTableModel({
    required super.id,
    required super.number,
    required super.seats,
    required super.location,
    required super.status,
    super.bookingId,
    super.guestName,
    super.timeRange,
    super.guestsCount,
    super.note,
  });

  factory DiningTableModel.fromJson(Map<String, dynamic> json) {
    return DiningTableModel(
      id: json['id']?.toString() ?? '',
      number: json['number']?.toString() ?? '',
      seats: (json['seats'] as num?)?.toInt() ?? 0,
      location: json['location']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      bookingId: json['booking_id']?.toString(),
      guestName: json['guest_name']?.toString(),
      timeRange: json['time_range']?.toString(),
      guestsCount: (json['guests_count'] as num?)?.toInt(),
      note: json['note']?.toString(),
    );
  }

  static TableStatus _parseStatus(String? status) {
    switch (status) {
      case 'occupied':
        return TableStatus.occupied;
      case 'reserved':
        return TableStatus.reserved;
      default:
        return TableStatus.free;
    }
  }
}
