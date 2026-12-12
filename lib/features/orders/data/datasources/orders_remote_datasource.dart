import '../../../../core/config/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';

class OrdersRemoteDataSource {
  final DioClient client;

  OrdersRemoteDataSource(this.client);

  Future<List<dynamic>> getOrders({String? status, String? query}) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.ordersUrl)) return [];
    final res = await client.dio.get(
      ApiEndpoints.ordersUrl,
      queryParameters: {
        if (status != null && status.isNotEmpty) 'status': status,
        if (query != null && query.isNotEmpty) 'q': query,
      },
    );
    return res.data as List<dynamic>? ?? [];
  }

  Future<Map<String, dynamic>> getOrderById(String id) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.orderByIdUrl(id))) return {};
    final res = await client.dio.get(ApiEndpoints.orderByIdUrl(id));
    return res.data as Map<String, dynamic>? ?? {};
  }

  Future<bool> createOrder(Map<String, dynamic> payload) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.ordersUrl)) return false;
    await client.dio.post(ApiEndpoints.ordersUrl, data: payload);
    return true;
  }

  Future<bool> addDish(String id, Map<String, dynamic> payload) async {
    final url = ApiEndpoints.orderItemsUrl(id);
    if (!ApiEndpoints.isEndpointConfigured(url)) return false;
    await client.dio.post(url, data: payload);
    return true;
  }

  Future<bool> addComment(String id, String comment) async {
    final url = ApiEndpoints.orderCommentsUrl(id);
    if (!ApiEndpoints.isEndpointConfigured(url)) return false;
    await client.dio.post(url, data: {'comment': comment});
    return true;
  }

  Future<bool> printReceipt(String id) async {
    final url = ApiEndpoints.orderReceiptUrl(id);
    if (!ApiEndpoints.isEndpointConfigured(url)) return false;
    await client.dio.post(url);
    return true;
  }

  Future<void> acceptPayment(String id) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.orderPayUrl(id))) return;
    await client.dio.post(ApiEndpoints.orderPayUrl(id));
  }

  Future<void> transferOrder(String id, String tableId) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.orderTransferUrl(id))) return;
    await client.dio.post(ApiEndpoints.orderTransferUrl(id), data: {'table_id': tableId});
  }

  Future<void> cancelOrder(String id, String reason) async {
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.orderCancelUrl(id))) return;
    await client.dio.post(ApiEndpoints.orderCancelUrl(id), data: {'reason': reason});
  }
}
