import '../../domain/entities/shift_dashboard.dart';
import '../../domain/repositories/shift_repository.dart';
import '../datasources/shift_remote_datasource.dart';

class ShiftRepositoryImpl implements ShiftRepository {
  final ShiftRemoteDataSource remote;

  ShiftRepositoryImpl(this.remote);

  @override
  Future<ShiftDashboard> getCurrentShift() async {
    final json = await remote.getCurrentShift();
    if (json.isEmpty) return const ShiftDashboard();

    return ShiftDashboard(
      hasData: true,
      title: json['title']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      bookingsToday: (json['bookings_today'] as num?)?.toInt() ?? 0,
      guestsToday: (json['guests_today'] as num?)?.toInt() ?? 0,
      occupiedTables: (json['occupied_tables'] as num?)?.toInt() ?? 0,
      totalTables: (json['total_tables'] as num?)?.toInt() ?? 0,
      activeOrders: (json['active_orders'] as num?)?.toInt() ?? 0,
      readyOrders: (json['ready_orders'] as num?)?.toInt() ?? 0,
      alertMessage: json['alert_message']?.toString() ?? '',
      adminName: json['admin_name']?.toString() ?? '',
      kitchenName: json['kitchen_name']?.toString() ?? '',
      waitersInShift: (json['waiters_in_shift'] as num?)?.toInt() ?? 0,
      freeTables: (json['free_tables'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      nextSeating: json['next_seating']?.toString() ?? '',
      waiterAssignments: (json['waiter_assignments'] as List<dynamic>? ?? [])
          .map((e) {
        final item = e as Map<String, dynamic>;
        return WaiterAssignment(
          waiterName: item['waiter_name']?.toString() ?? '',
          tables: (item['tables'] as List<dynamic>? ?? [])
              .map((t) => t.toString())
              .toList(),
        );
      })
          .toList(),
      upcomingBookings: (json['upcoming_bookings'] as List<dynamic>? ?? [])
          .map((e) {
        final item = e as Map<String, dynamic>;
        return ShiftBookingPreview(
          time: item['time']?.toString() ?? '',
          guestName: item['guest_name']?.toString() ?? '',
          details: item['details']?.toString() ?? '',
          status: item['status']?.toString() ?? '',
        );
      }).toList(),
    );
  }
}
