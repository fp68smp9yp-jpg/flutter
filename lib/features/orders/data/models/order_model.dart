import '../../domain/entities/order.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.number,
    required super.targetLabel,
    required super.openedAt,
    required super.elapsedMinutes,
    required super.guestsCount,
    required super.waiterName,
    required super.status,
    required super.dishesCount,
    required super.subtotal,
    required super.discount,
    required super.serviceFee,
    required super.totalAmount,
    super.currency,
    super.isPaid,
    super.dishes,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id']?.toString() ?? '',
      number: json['number']?.toString() ?? '',
      targetLabel: json['target_label']?.toString() ?? '',
      openedAt: json['opened_at']?.toString() ?? '',
      elapsedMinutes: (json['elapsed_minutes'] as num?)?.toInt() ?? 0,
      guestsCount: (json['guests_count'] as num?)?.toInt() ?? 0,
      waiterName: json['waiter_name']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      dishesCount: (json['dishes_count'] as num?)?.toInt() ?? 0,
      subtotal: (json['subtotal'] as num?) ?? 0,
      discount: (json['discount'] as num?) ?? 0,
      serviceFee: (json['service_fee'] as num?) ?? 0,
      totalAmount: (json['total_amount'] as num?) ?? 0,
      currency: json['currency']?.toString() ?? '',
      isPaid: json['is_paid'] == true,
      dishes: (json['dishes'] as List<dynamic>? ?? [])
          .map((d) {
        final item = d as Map<String, dynamic>;
        return OrderDish(
          id: item['id']?.toString() ?? '',
          name: item['name']?.toString() ?? '',
          imageUrl: item['image_url']?.toString(),
          quantity: (item['quantity'] as num?)?.toInt() ?? 1,
          unitPrice: (item['unit_price'] as num?) ?? 0,
          totalPrice: (item['total_price'] as num?) ?? 0,
          statusLabel: item['status_label']?.toString() ?? '',
          note: item['note']?.toString() ?? '',
        );
      })
          .toList(),
    );
  }

  static OrderStatus _parseStatus(String? status) {
    switch (status) {
      case 'new':
        return OrderStatus.newOrder;
      case 'ready':
        return OrderStatus.ready;
      case 'completed':
        return OrderStatus.completed;
      default:
        return OrderStatus.cooking;
    }
  }
}