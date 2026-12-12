import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/orders_remote_datasource.dart';
import '../models/order_model.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remote;

  OrdersRepositoryImpl(this.remote);

  @override
  Future<List<OrderEntity>> getOrders({OrderStatus? status, String? query}) async {
    final list = await remote.getOrders(status: status?.name, query: query);
    return list
        .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OrderEntity?> getOrderById(String id) async {
    final json = await remote.getOrderById(id);
    if (json.isEmpty) return null;
    return OrderModel.fromJson(json);
  }

  @override
  Future<bool> createOrder(Map<String, dynamic> payload) => remote.createOrder(payload);

  @override
  Future<bool> addDish(String id, Map<String, dynamic> payload) => remote.addDish(id, payload);

  @override
  Future<bool> addComment(String id, String comment) => remote.addComment(id, comment);

  @override
  Future<bool> printReceipt(String id) => remote.printReceipt(id);

  @override
  Future<void> acceptPayment(String id) => remote.acceptPayment(id);

  @override
  Future<void> transferOrder(String id, String tableId) =>
      remote.transferOrder(id, tableId);

  @override
  Future<void> cancelOrder(String id, String reason) =>
      remote.cancelOrder(id, reason);
}
