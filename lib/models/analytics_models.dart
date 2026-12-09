import 'package:flutter/material.dart';
import 'overview_models.dart';

enum AnalyticsPeriodType { today, last7Days, month, custom }

extension AnalyticsPeriodTypeExt on AnalyticsPeriodType {
  String get apiValue {
    switch (this) {
      case AnalyticsPeriodType.today:
        return 'today';
      case AnalyticsPeriodType.last7Days:
        return '7d';
      case AnalyticsPeriodType.month:
        return 'month';
      case AnalyticsPeriodType.custom:
        return 'custom';
    }
  }

  String get label {
    switch (this) {
      case AnalyticsPeriodType.today:
        return 'Сегодня';
      case AnalyticsPeriodType.last7Days:
        return '7 дней';
      case AnalyticsPeriodType.month:
        return 'Месяц';
      case AnalyticsPeriodType.custom:
        return 'Выбрать даты';
    }
  }
}

class ComparisonRowItem {
  final String metricTitle;
  final String previousLabel;
  final String previousValue;
  final String currentLabel;
  final String currentValue;
  final String changeLabel;

  const ComparisonRowItem({
    required this.metricTitle,
    required this.previousLabel,
    required this.previousValue,
    required this.currentLabel,
    required this.currentValue,
    required this.changeLabel,
  });

  factory ComparisonRowItem.fromJson(Map<String, dynamic> json) {
    return ComparisonRowItem(
      metricTitle: json['metric']?.toString() ??
          json['title']?.toString() ??
          'Показатель',
      previousLabel: json['previous_label']?.toString() ?? 'Предыдущий период',
      previousValue: json['previous_value']?.toString() ?? '0',
      currentLabel: json['current_label']?.toString() ?? 'Текущий период',
      currentValue: json['current_value']?.toString() ?? '0',
      changeLabel: json['change']?.toString() ?? '0%',
    );
  }
}

/// В аналитике нет карточки «Бронирования» и нет канала «Доставка».
class AnalyticsReportData {
  final String periodText;
  final String comparisonText;
  final double revenue;
  final String revenueDeltaLabel;
  final int paidOrders;
  final String ordersDeltaLabel;
  final double averageCheck;
  final String averageCheckDeltaLabel;
  final String salesCaption;
  final List<ChartIntervalPoint> salesSeries;
  final List<OrderChannelItem> channels;
  final String comparisonSubtitle;
  final List<ComparisonRowItem> comparisons;
  final String footnote;

  const AnalyticsReportData({
    required this.periodText,
    required this.comparisonText,
    required this.revenue,
    required this.revenueDeltaLabel,
    required this.paidOrders,
    required this.ordersDeltaLabel,
    required this.averageCheck,
    required this.averageCheckDeltaLabel,
    required this.salesCaption,
    required this.salesSeries,
    required this.channels,
    required this.comparisonSubtitle,
    required this.comparisons,
    required this.footnote,
  });

  factory AnalyticsReportData.fromJson(Map<String, dynamic> json) {
    final periodObj = json['period'] is Map<String, dynamic>
        ? json['period'] as Map<String, dynamic>
        : <String, dynamic>{};
    final compObj = json['comparison'] is Map<String, dynamic>
        ? json['comparison'] as Map<String, dynamic>
        : <String, dynamic>{};

    final rawSeries = (json['series'] ??
        json['sales_series'] ??
        []) as List<dynamic>;
    final series = rawSeries
        .whereType<Map<String, dynamic>>()
        .map(ChartIntervalPoint.fromJson)
        .toList();

    // Исключаем «Доставку» на уровне модели.
    final rawChannels = (json['channels'] ??
        json['order_sources'] ??
        []) as List<dynamic>;
    final filteredChannels = rawChannels
        .whereType<Map<String, dynamic>>()
        .map(OrderChannelItem.fromJson)
        .where((c) => !c.isExcludedDelivery)
        .toList();

    final rawComparisons = (json['comparisons'] ??
        compObj['items'] ??
        []) as List<dynamic>;
    final comparisons = rawComparisons
        .whereType<Map<String, dynamic>>()
        .map(ComparisonRowItem.fromJson)
        .toList();

    return AnalyticsReportData(
      periodText: periodObj['label']?.toString() ??
          json['period_label']?.toString() ??
          '',
      comparisonText: compObj['label']?.toString() ??
          json['comparison_label']?.toString() ??
          '',
      revenue: _toDouble(json['revenue']),
      revenueDeltaLabel: json['revenue_delta']?.toString() ?? '',
      paidOrders: _toInt(json['paid_orders']),
      ordersDeltaLabel: json['orders_delta']?.toString() ?? '',
      averageCheck: _toDouble(json['average_check']),
      averageCheckDeltaLabel: json['average_check_delta']?.toString() ?? '',
      salesCaption: json['sales_caption']?.toString() ??
          'Оплаченные заказы по интервалам',
      salesSeries: series,
      channels: filteredChannels,
      comparisonSubtitle: compObj['subtitle']?.toString() ??
          json['comparison_subtitle']?.toString() ??
          'Сравнение с предыдущим периодом',
      comparisons: comparisons,
      footnote: json['footnote']?.toString() ??
          'База расчёта — оплаченные заказы. Все суммы указаны в сомах.',
    );
  }
}

class CustomDateRangeParam {
  final DateTimeRange range;
  const CustomDateRangeParam(this.range);

  String get startIso => range.start.toIso8601String().split('T').first;
  String get endIso => range.end.toIso8601String().split('T').first;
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