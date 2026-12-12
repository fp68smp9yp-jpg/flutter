import '../../../../core/config/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';

class BookingsRemoteDataSource {
  final DioClient client;

  BookingsRemoteDataSource(this.client);

  Future<List<dynamic>> getBookings({
    String? date,
    String? status,
    String? query,
  }) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingsUrl)) return [];
    final res = await client.dio.get(
      ApiEndpoints.bookingsUrl,
      queryParameters: {
        if (date != null && date.isNotEmpty) 'date': date,
        if (status != null && status.isNotEmpty) 'status': status,
        if (query != null && query.isNotEmpty) 'q': query,
      },
    );
    return res.data as List<dynamic>? ?? [];
  }

  Future<Map<String, dynamic>> getBookingById(String id) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingByIdUrl(id))) return {};
    final res = await client.dio.get(ApiEndpoints.bookingByIdUrl(id));
    return res.data as Map<String, dynamic>? ?? {};
  }

  Future<Map<String, dynamic>> createBooking(Map<String, dynamic> payload) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingsUrl)) return {};
    final res = await client.dio.post(ApiEndpoints.bookingsUrl, data: payload);
    return res.data as Map<String, dynamic>? ?? {};
  }

  Future<Map<String, dynamic>> updateBooking(String id, Map<String, dynamic> payload) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingByIdUrl(id))) return {};
    final res = await client.dio.put(ApiEndpoints.bookingByIdUrl(id), data: payload);
    return res.data as Map<String, dynamic>? ?? {};
  }

  Future<void> markGuestArrived(String id) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingCheckInUrl(id))) return;
    await client.dio.post(ApiEndpoints.bookingCheckInUrl(id));
  }

  Future<void> cancelBooking(String id) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingCancelUrl(id))) return;
    await client.dio.post(ApiEndpoints.bookingCancelUrl(id));
  }
}
