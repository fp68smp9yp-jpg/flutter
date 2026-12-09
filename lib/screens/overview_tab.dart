import 'package:flutter/material.dart';
import '../controllers/owner_dashboard_controller.dart';
import '../core/theme/maison_theme.dart';
import '../models/overview_models.dart';
import '../widgets/kpi_metric_card.dart';
import '../widgets/operational_pulse_card.dart';
import '../widgets/order_channels_card.dart';
import '../widgets/period_selector_bar.dart';
import '../widgets/popular_dishes_card.dart';
import '../widgets/rhythm_bar_chart_card.dart';

class OverviewTab extends StatelessWidget {
  final OwnerDashboardController controller;

  const OverviewTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final data = controller.overviewData;

    return RefreshIndicator(
      onRefresh: () => controller.loadOverview(period: controller.overviewPeriod),
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          if (data != null && data.dateSubtitle.isNotEmpty)
            Text(
              data.dateSubtitle,
              style: const TextStyle(
                fontSize: 13,
                color: MaisonColors.textSecondary,
              ),
            ),
          const SizedBox(height: 6),
          const Text(
            'Обзор ресторана',
            style: TextStyle(
              fontSize: 30,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Главные показатели дня — в одном взгляде.',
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
              onPressed: controller.openAnalyticsTabFromOverview,
              child: const Text(
                'Открыть аналитику',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 14),
          PeriodSelectorBar(
            options: OverviewPeriod.values
                .map((p) => PeriodChipOption(id: p.name, label: p.label))
                .toList(),
            selectedId: controller.overviewPeriod.name,
            onSelect: (id) {
              final selected = OverviewPeriod.values.firstWhere((e) => e.name == id);
              controller.loadOverview(period: selected);
            },
          ),
          const SizedBox(height: 18),
          if (controller.isOverviewLoading && data == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (controller.overviewError != null && data == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                controller.overviewError!,
                style: const TextStyle(color: Colors.red),
              ),
            )
          else if (data != null) ...[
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
              Row(
                children: [
                  Expanded(
                    child: KpiMetricCard(
                      title: 'Бронирования',
                      value: '${data.reservationsCount}',
                      subtitle: data.guestsSubtitle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: KpiMetricCard(
                      title: 'Средний чек',
                      value: '${data.averageCheck.toStringAsFixed(0)} сом',
                      subtitle: data.averageCheckDeltaLabel,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              RhythmBarChartCard(
                cardTitle: 'Ритм дня',
                cardSubtitle: '${controller.overviewPeriod.label} · оплаченные заказы',
                totalRevenueText: '${data.revenue.toStringAsFixed(0)} сом',
                dateBadgeText: controller.overviewPeriod.label,
                captionText: data.rhythmCaption,
                items: data.rhythmSeries,
              ),
              const SizedBox(height: 18),
              OrderChannelsCard(
                subtitle: '${data.paidOrders} оплаченных заказов',
                channels: data.channels,
              ),
              const SizedBox(height: 18),
              PopularDishesCard(dishes: data.popularDishes),
              const SizedBox(height: 18),
              OperationalPulseCard(pulse: data.pulse),
              const SizedBox(height: 16),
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