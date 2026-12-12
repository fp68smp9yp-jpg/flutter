import 'package:flutter/material.dart';
import '../controllers/owner_dashboard_controller.dart';
import '../core/theme/maison_theme.dart';
import '../models/analytics_models.dart';
import '../widgets/comparison_table_card.dart';
import '../widgets/kpi_metric_card.dart';
import '../widgets/order_channels_card.dart';
import '../widgets/period_selector_bar.dart';
import '../widgets/rhythm_bar_chart_card.dart';

class AnalyticsTab extends StatelessWidget {
  final OwnerDashboardController controller;

  const AnalyticsTab({super.key, required this.controller});

  Future<void> _onPeriodSelected(BuildContext context, String id) async {
    final selected =
    AnalyticsPeriodType.values.firstWhere((e) => e.name == id);

    if (selected == AnalyticsPeriodType.custom) {
      final now = DateTime.now();
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime(now.year - 2),
        lastDate: DateTime(now.year + 1),
        initialDateRange: controller.customDateRange?.range ??
            DateTimeRange(
              start: now.subtract(const Duration(days: 6)),
              end: now,
            ),
      );
      if (picked != null) {
        await controller.loadAnalytics(
          periodType: AnalyticsPeriodType.custom,
          customRange: CustomDateRangeParam(picked),
        );
      }
      return;
    }

    await controller.loadAnalytics(periodType: selected);
  }

  @override
  Widget build(BuildContext context) {
    final data = controller.analyticsData;

    return RefreshIndicator(
      onRefresh: () => controller.loadAnalytics(
        periodType: controller.analyticsPeriod,
        customRange: controller.customDateRange,
      ),
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Аналитика',
            style: TextStyle(
              fontSize: 30,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Продажи, каналы и сравнение результатов.',
            style: TextStyle(fontSize: 14, color: MaisonColors.textSecondary),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: MaisonColors.goldAccent,
                foregroundColor: MaisonColors.textPrimary,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              onPressed: controller.exportCurrentReport,
              child: const Text(
                'Экспорт отчёта',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          if (controller.exportStatusMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              controller.exportStatusMessage!,
              style: const TextStyle(
                fontSize: 12,
                color: MaisonColors.oliveGreen,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MaisonColors.cardSurface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: MaisonColors.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Период отчёта',
                  style: TextStyle(
                    fontSize: 13,
                    color: MaisonColors.oliveGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  controller.customDateRange != null &&
                      controller.analyticsPeriod ==
                          AnalyticsPeriodType.custom
                      ? '${controller.customDateRange!.startIso} — ${controller.customDateRange!.endIso}'
                      : (data?.periodText.isNotEmpty == true
                      ? data!.periodText
                      : controller.analyticsPeriod.label),
                  style: const TextStyle(
                    fontSize: 15,
                    color: MaisonColors.textPrimary,
                  ),
                ),
                if (data?.comparisonText.isNotEmpty == true) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Сравнение с предыдущим периодом',
                    style: TextStyle(
                      fontSize: 13,
                      color: MaisonColors.oliveGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data!.comparisonText,
                    style: const TextStyle(
                      fontSize: 14,
                      color: MaisonColors.textPrimary,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                PeriodSelectorBar(
                  twoColumns: true,
                  options: AnalyticsPeriodType.values
                      .map((p) => PeriodChipOption(id: p.name, label: p.label))
                      .toList(),
                  selectedId: controller.analyticsPeriod.name,
                  onSelect: (id) => _onPeriodSelected(context, id),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (controller.isAnalyticsLoading && data == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (controller.analyticsError != null && data == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                controller.analyticsError!,
                style: const TextStyle(color: Colors.red),
              ),
            )
          else if (data != null) ...[
              // Карточка «Бронирования» здесь отсутствует по требованию.
              Row(
                children: [
                  Expanded(
                    child: KpiMetricCard(
                      title: 'Выручка',
                      value: '${data.revenue.toStringAsFixed(0)} сом',
                      subtitle: data.revenueDeltaLabel,
                      darkCard: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: KpiMetricCard(
                      title: 'Оплачено заказов',
                      value: '${data.paidOrders}',
                      subtitle: data.ordersDeltaLabel,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              KpiMetricCard(
                title: 'Средний чек',
                value: '${data.averageCheck.toStringAsFixed(0)} сом',
                subtitle: data.averageCheckDeltaLabel,
              ),
              const SizedBox(height: 18),
              RhythmBarChartCard(
                cardTitle: 'Продажи за день',
                cardSubtitle: 'Выручка по временным интервалам',
                totalRevenueText: '${data.revenue.toStringAsFixed(0)} сом',
                dateBadgeText: controller.analyticsPeriod.label,
                captionText: data.salesCaption,
                items: data.salesSeries,
              ),
              const SizedBox(height: 18),
              OrderChannelsCard(
                subtitle: 'Распределение ${data.paidOrders} оплат',
                channels: data.channels,
                showAmountsList: true,
              ),
              const SizedBox(height: 18),
              ComparisonTableCard(
                subtitle: data.comparisonSubtitle,
                items: data.comparisons,
              ),
              const SizedBox(height: 14),
              Text(
                data.footnote,
                style: const TextStyle(
                  fontSize: 12,
                  color: MaisonColors.textSecondary,
                ),
              ),
            ],
        ],
      ),
    );
  }
}