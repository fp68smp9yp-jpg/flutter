import '../../../../core/config/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';

class AuthRemoteDataSource {
  final DioClient client;

  AuthRemoteDataSource(this.client);

  Future<Map<String, dynamic>> login({
    required String login,
    required String password,
  }) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.authLoginUrl)) return {};
    final res = await client.dio.post(
      ApiEndpoints.authLoginUrl,
      data: {'login': login, 'password': password},
    );
    return res.data as Map<String, dynamic>? ?? {};
  }

  Future<Map<String, dynamic>> getCurrentStaff() async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.authMeUrl)) return {};
    final res = await client.dio.get(ApiEndpoints.authMeUrl);
    return res.data as Map<String, dynamic>? ?? {};
  }
}
