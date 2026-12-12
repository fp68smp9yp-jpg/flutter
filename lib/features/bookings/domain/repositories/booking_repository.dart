import '../entities/booking.dart';

abstract class BookingsRepository {
  Future<List<Booking>> getBookings({
    String? date,
    BookingStatus? status,
    String? query,
  });
  Future<Booking?> getBookingById(String id);
  Future<Booking?> createBooking(Map<String, dynamic> payload);
  Future<Booking?> updateBooking(String id, Map<String, dynamic> payload);
  Future<void> markGuestArrived(String id);
  Future<void> cancelBooking(String id);
}