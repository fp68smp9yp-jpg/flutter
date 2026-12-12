enum OrderStatus {
  newOrder,
  cooking,
  ready,
  completed,
}

class OrderDish {
  final String id;
  final String name;
  final String? imageUrl;
  final int quantity;
  final num unitPrice;
  final num totalPrice;
  final String statusLabel;
  final String note;

  const OrderDish({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.statusLabel,
    this.note = '',
  });
}

class OrderEntity {
  final String id;
  final String number;
  final String targetLabel;
  final String openedAt;
  final int elapsedMinutes;
  final int guestsCount;
  final String waiterName;
  final OrderStatus status;
  final int dishesCount;
  final num subtotal;
  final num discount;
  final num serviceFee;
  final num totalAmount;
  final String currency;
  final bool isPaid;
  final List<OrderDish> dishes;

  const OrderEntity({
    required this.id,
    required this.number,
    required this.targetLabel,
    required this.openedAt,
    required this.elapsedMinutes,
    required this.guestsCount,
    required this.waiterName,
    required this.status,
    required this.dishesCount,
    required this.subtotal,
    required this.discount,
    required this.serviceFee,
    required this.totalAmount,
    this.currency = '',
    this.isPaid = false,
    this.dishes = const [],
  });
}