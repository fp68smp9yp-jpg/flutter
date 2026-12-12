enum BookingStatus {
  confirmed,
  inHall,
  pending,
  cancelled,
}

class BookingHistoryEntry {
  final String title;
  final String meta;

  const BookingHistoryEntry({required this.title, required this.meta});
}

class Booking {
  final String id;
  final String code;
  final String guestName;
  final String guestPhone;
  final int previousVisits;
  final String date;
  final String timeRange;
  final String startTime;
  final int durationHours;
  final int guestsCount;
  final String tableId;
  final String tableLabel;
  final String zone;
  final String source;
  final BookingStatus status;
  final String wishes;
  final String responsibleStaff;
  final List<BookingHistoryEntry> history;

  const Booking({
    required this.id,
    required this.code,
    required this.guestName,
    required this.guestPhone,
    this.previousVisits = 0,
    required this.date,
    required this.timeRange,
    required this.startTime,
    this.durationHours = 2,
    required this.guestsCount,
    required this.tableId,
    required this.tableLabel,
    required this.zone,
    required this.source,
    required this.status,
    this.wishes = '',
    this.responsibleStaff = '',
    this.history = const [],
  });
}
