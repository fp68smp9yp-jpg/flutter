import '../entities/order.dart';

abstract class OrdersRepository {
  Future<List<OrderEntity>> getOrders({OrderStatus? status, String? query});
  Future<OrderEntity?> getOrderById(String id);
  Future<bool> createOrder(Map<String, dynamic> payload);
  Future<bool> addDish(String id, Map<String, dynamic> payload);
  Future<bool> addComment(String id, String comment);
  Future<bool> printReceipt(String id);
  Future<void> acceptPayment(String id);
  Future<void> transferOrder(String id, String tableId);
  Future<void> cancelOrder(String id, String reason);
}
