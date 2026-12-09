enum OverviewPeriod { today, yesterday, last7Days }

extension OverviewPeriodExt on OverviewPeriod {
  String get apiValue {
    switch (this) {
      case OverviewPeriod.today:
        return 'today';
      case OverviewPeriod.yesterday:
        return 'yesterday';
      case OverviewPeriod.last7Days:
        return '7d';
    }
  }

  String get label {
    switch (this) {
      case OverviewPeriod.today:
        return 'Сегодня';
      case OverviewPeriod.yesterday:
        return 'Вчера';
      case OverviewPeriod.last7Days:
        return '7 дней';
    }
  }
}

class ChartIntervalPoint {
  final String label;
  final double value;
  final bool isHighlight;

  const ChartIntervalPoint({
    required this.label,
    required this.value,
    this.isHighlight = false,
  });

  factory ChartIntervalPoint.fromJson(Map<String, dynamic> json) {
    return ChartIntervalPoint(
      label: json['label']?.toString() ??
          json['interval']?.toString() ??
          json['time']?.toString() ??
          '',
      value: _toDouble(json['revenue'] ?? json['value'] ?? json['amount']),
      isHighlight: json['is_highlight'] == true || json['highlight'] == true,
    );
  }
}

/// В источниках заказов оставляем только «В зале» и «С собой» (без доставки).
class OrderChannelItem {
  final String key;
  final String title;
  final int ordersCount;
  final double percent;
  final double amount;

  const OrderChannelItem({
    required this.key,
    required this.title,
    required this.ordersCount,
    required this.percent,
    required this.amount,
  });

  bool get isExcludedDelivery {
    final k = key.toLowerCase();
    final t = title.toLowerCase();
    return k.contains('delivery') ||
        k.contains('достав') ||
        t.contains('достав');
  }

  factory OrderChannelItem.fromJson(Map<String, dynamic> json) {
    final rawKey = json['channel']?.toString() ??
        json['source']?.toString() ??
        json['key']?.toString() ??
        '';
    final rawTitle = json['title']?.toString() ??
        json['name']?.toString() ??
        _mapChannelTitle(rawKey);

    return OrderChannelItem(
      key: rawKey,
      title: rawTitle,
      ordersCount: _toInt(json['orders_count'] ?? json['count'] ?? json['orders']),
      percent: _toDouble(json['percent'] ?? json['share']),
      amount: _toDouble(json['amount'] ?? json['revenue'] ?? json['total']),
    );
  }

  static String _mapChannelTitle(String key) {
    switch (key.toLowerCase()) {
      case 'dine_in':
      case 'hall':
      case 'in_hall':
        return 'В зале';
      case 'takeaway':
      case 'pickup':
      case 'to_go':
        return 'С собой';
      default:
        return key;
    }
  }
}

class PopularDishItem {
  final String name;
  final double price;
  final int portionsSold;
  final String? imageUrl;

  const PopularDishItem({
    required this.name,
    required this.price,
    required this.portionsSold,
    this.imageUrl,
  });

  factory PopularDishItem.fromJson(Map<String, dynamic> json) {
    return PopularDishItem(
      name: json['name']?.toString() ?? json['title']?.toString() ?? 'Блюдо',
      price: _toDouble(json['price'] ?? json['unit_price']),
      portionsSold: _toInt(
        json['portions_sold'] ?? json['portions'] ?? json['quantity'] ?? json['count'],
      ),
      imageUrl: json['image']?.toString() ?? json['image_url']?.toString(),
    );
  }
}

class OperationalPulseData {
  final int activeOrders;
  final int occupiedTables;
  final int totalTables;
  final String nextReservationText;
  final String statusNote;

  const OperationalPulseData({
    required this.activeOrders,
    required this.occupiedTables,
    required this.totalTables,
    required this.nextReservationText,
    required this.statusNote,
  });

  factory OperationalPulseData.fromJson(Map<String, dynamic> json) {
    return OperationalPulseData(
      activeOrders: _toInt(json['active_orders'] ?? json['current_orders']),
      occupiedTables: _toInt(json['occupied_tables'] ?? json['busy_tables']),
      totalTables: _toInt(json['total_tables'] ?? 12),
      nextReservationText: json['next_reservation']?.toString() ?? '—',
      statusNote: json['status_note']?.toString() ??
          json['summary_note']?.toString() ??
          '',
    );
  }
}

class ShiftOverviewData {
  final String dateSubtitle;
  final double revenue;
  final String revenueDeltaLabel;
  final int paidOrders;
  final String ordersDeltaLabel;
  final int reservationsCount;
  final String guestsSubtitle;
  final double averageCheck;
  final String averageCheckDeltaLabel;
  final String rhythmCaption;
  final List<ChartIntervalPoint> rhythmSeries;
  final List<OrderChannelItem> channels;
  final List<PopularDishItem> popularDishes;
  final OperationalPulseData pulse;
  final String footnote;

  const ShiftOverviewData({
    required this.dateSubtitle,
    required this.revenue,
    required this.revenueDeltaLabel,
    required this.paidOrders,
    required this.ordersDeltaLabel,
    required this.reservationsCount,
    required this.guestsSubtitle,
    required this.averageCheck,
    required this.averageCheckDeltaLabel,
    required this.rhythmCaption,
    required this.rhythmSeries,
    required this.channels,
    required this.popularDishes,
    required this.pulse,
    required this.footnote,
  });

  factory ShiftOverviewData.fromJson(Map<String, dynamic> json) {
    final summary = json['summary'] is Map<String, dynamic>
        ? json['summary'] as Map<String, dynamic>
        : <String, dynamic>{};
    final kpis = json['kpis'] is Map<String, dynamic>
        ? json['kpis'] as Map<String, dynamic>
        : <String, dynamic>{};
    final quickStats = json['quick_stats'] is Map<String, dynamic>
        ? json['quick_stats'] as Map<String, dynamic>
        : <String, dynamic>{};

    final rawSeries = (json['rhythm_series'] ??
        json['hourly_series'] ??
        json['series'] ??
        []) as List<dynamic>;
    final series = rawSeries
        .whereType<Map<String, dynamic>>()
        .map(ChartIntervalPoint.fromJson)
        .toList();

    // Фильтруем доставку: оставляем только «В зале» и «С собой».
    final rawChannels = (json['channels'] ??
        json['order_sources'] ??
        []) as List<dynamic>;
    final filteredChannels = rawChannels
        .whereType<Map<String, dynamic>>()
        .map(OrderChannelItem.fromJson)
        .where((c) => !c.isExcludedDelivery)
        .toList();

    final rawDishes = (json['popular_dishes'] ?? []) as List<dynamic>;
    final dishes = rawDishes
        .whereType<Map<String, dynamic>>()
        .map(PopularDishItem.fromJson)
        .toList();

    final pulseMap = json['operational_pulse'] is Map<String, dynamic>
        ? json['operational_pulse'] as Map<String, dynamic>
        : (json['pulse'] is Map<String, dynamic>
        ? json['pulse'] as Map<String, dynamic>
        : quickStats);

    return ShiftOverviewData(
      dateSubtitle: json['date_label']?.toString() ??
          summary['date_label']?.toString() ??
          '',
      revenue: _toDouble(
        kpis['revenue'] ?? summary['revenue'] ?? json['revenue'],
      ),
      revenueDeltaLabel: kpis['revenue_delta']?.toString() ??
          summary['revenue_delta']?.toString() ??
          '',
      paidOrders: _toInt(
        kpis['paid_orders'] ?? summary['paid_orders'] ?? json['paid_orders'],
      ),
      ordersDeltaLabel: kpis['orders_delta']?.toString() ??
          summary['orders_delta']?.toString() ??
          '',
      reservationsCount: _toInt(
        kpis['reservations_count'] ??
            summary['reservations_count'] ??
            json['reservations_count'],
      ),
      guestsSubtitle: kpis['guests_label']?.toString() ??
          summary['guests_label']?.toString() ??
          '',
      averageCheck: _toDouble(
        kpis['average_check'] ??
            summary['average_check'] ??
            json['average_check'],
      ),
      averageCheckDeltaLabel: kpis['average_check_delta']?.toString() ??
          summary['average_check_delta']?.toString() ??
          '',
      rhythmCaption: json['rhythm_caption']?.toString() ??
          'Оплаченные заказы · интервалы выручки',
      rhythmSeries: series,
      channels: filteredChannels,
      popularDishes: dishes,
      pulse: OperationalPulseData.fromJson(pulseMap),
      footnote: json['footnote']?.toString() ??
          'Выручка учитывает только оплаченные заказы.',
    );
  }
}

double _toDouble(dynamic v) {
  if (v == null) return 0;
  if (v is num) return v.toDouble();
  return double.tryParse(v.toString().replaceAll(' ', '')) ?? 0;
}

int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is num) return v.toInt();
  return int.tryParse(v.toString().replaceAll(' ', '')) ?? 0;
}