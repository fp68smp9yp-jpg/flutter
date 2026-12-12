import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/bookings_remote_datasource.dart';
import '../models/booking_model.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsRemoteDataSource remote;

  BookingsRepositoryImpl(this.remote);

  @override
  Future<List<Booking>> getBookings({
    String? date,
    BookingStatus? status,
    String? query,
  }) async {
    final list = await remote.getBookings(
      date: date,
      status: status?.name,
      query: query,
    );
    return list
        .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Booking?> getBookingById(String id) async {
    final json = await remote.getBookingById(id);
    if (json.isEmpty) return null;
    return BookingModel.fromJson(json);
  }

  @override
  Future<Booking?> createBooking(Map<String, dynamic> payload) async {
    final json = await remote.createBooking(payload);
    if (json.isEmpty) return null;
    return BookingModel.fromJson(json);
  }

  @override
  Future<Booking?> updateBooking(String id, Map<String, dynamic> payload) async {
    final json = await remote.updateBooking(id, payload);
    if (json.isEmpty) return null;
    return BookingModel.fromJson(json);
  }

  @override
  Future<void> markGuestArrived(String id) => remote.markGuestArrived(id);

  @override
  Future<void> cancelBooking(String id) => remote.cancelBooking(id);
}
