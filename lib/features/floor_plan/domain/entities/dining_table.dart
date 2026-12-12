enum TableStatus {
  occupied, // Зелёный: люди сидят
  reserved, // Оранжевый: забронирован
  free,     // Белый: свободен
}

class DiningTable {
  final String id;
  final String number;
  final int seats;
  final String location;
  final TableStatus status;
  final String? bookingId;
  final String? guestName;
  final String? timeRange;
  final int? guestsCount;
  final String? note;

  const DiningTable({
    required this.id,
    required this.number,
    required this.seats,
    required this.location,
    required this.status,
    this.bookingId,
    this.guestName,
    this.timeRange,
    this.guestsCount,
    this.note,
  });
}