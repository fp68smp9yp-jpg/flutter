import '../../../../core/config/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';

class FloorPlanRemoteDataSource {
  final DioClient client;

  FloorPlanRemoteDataSource(this.client);

  Future<List<dynamic>> getTables({String? zone, String? time}) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.tablesUrl)) return [];
    final res = await client.dio.get(
      ApiEndpoints.tablesUrl,
      queryParameters: {
        if (zone != null && zone.isNotEmpty) 'zone': zone,
        if (time != null && time.isNotEmpty) 'time': time,
      },
    );
    return res.data as List<dynamic>? ?? [];
  }

  Future<void> assignBooking({
    required String tableId,
    required String bookingId,
  }) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.assignTableUrl(tableId))) return;
    await client.dio.post(
      ApiEndpoints.assignTableUrl(tableId),
      data: {'booking_id': bookingId},
    );
  }
}
