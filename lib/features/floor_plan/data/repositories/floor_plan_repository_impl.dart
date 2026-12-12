import '../../domain/entities/dining_table.dart';
import '../../domain/repositories/floor_plan_repository.dart';
import '../datasources/floor_plan_remote_datasource.dart';

class FloorPlanRepositoryImpl implements FloorPlanRepository {
  final FloorPlanRemoteDataSource remote;

  FloorPlanRepositoryImpl(this.remote);

  @override
  Future<List<DiningTable>> getTables({String? zone, String? time}) async {
    final list = await remote.getTables(zone: zone, time: time);
    return list.map((raw) {
      final json = raw as Map<String, dynamic>;
      return DiningTable(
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
    }).toList();
  }

  @override
  Future<void> assignBooking({
    required String tableId,
    required String bookingId,
  }) =>
      remote.assignBooking(tableId: tableId, bookingId: bookingId);

  TableStatus _parseStatus(String? status) {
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