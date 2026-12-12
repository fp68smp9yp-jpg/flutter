import '../../../../core/config/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';

class ShiftRemoteDataSource {
  final DioClient client;

  ShiftRemoteDataSource(this.client);

  Future<Map<String, dynamic>> getCurrentShift() async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.shiftUrl)) return {};
    final res = await client.dio.get(ApiEndpoints.shiftUrl);
    return res.data as Map<String, dynamic>? ?? {};
  }
}
