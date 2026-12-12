import '../entities/dining_table.dart';

abstract class FloorPlanRepository {
  Future<List<DiningTable>> getTables({String? zone, String? time});
  Future<void> assignBooking({required String tableId, required String bookingId});
}