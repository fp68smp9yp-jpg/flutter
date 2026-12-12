import 'package:flutter/material.dart';
import '../../../../core/config/api_endpoints.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../../../core/widgets/maison_empty_state.dart';
import '../../../../core/widgets/maison_kpi_card.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../widgets/order_card.dart';

class OrdersListPage extends StatefulWidget {
  final OrdersRepository repository;
  final ValueChanged<OrderEntity> onOpenOrder;

  const OrdersListPage({
    super.key,
    required this.repository,
    required this.onOpenOrder,
  });

  @override
  State<OrdersListPage> createState() => _OrdersListPageState();
}

class _OrdersListPageState extends State<OrdersListPage> {
  OrderStatus? _filter;
  String _query = '';
  late Future<List<OrderEntity>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = widget.repository.getOrders(status: _filter, query: _query);
  }

  Future<void> _openNewOrderDialog() async {
    final tableCtrl = TextEditingController();
    final noteCtrl = TextEditingController();

    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Новый заказ', style: AppTypography.sectionTitle),
              const SizedBox(height: 12),
              TextField(
                controller: tableCtrl,
                decoration: const InputDecoration(
                  labelText: 'Стол (например: T04 или С собой)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteCtrl,
                decoration: const InputDecoration(
                  labelText: 'Комментарий / Блюда',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              MaisonButton(
                label: 'Создать заказ',
                onPressed: () async {
                  if (tableCtrl.text.trim().isEmpty) return;
                  try {
                    final created = await widget.repository.createOrder({
                      'table_id': tableCtrl.text.trim(),
                      'note': noteCtrl.text.trim(),
                    });
                    if (created && sheetContext.mounted) {
                      Navigator.pop(sheetContext, true);
                    } else if (sheetContext.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('URL API заказов ещё не подключён. Заказ не создан.')),
                      );
                    }
                  } catch (_) {
                    if (sheetContext.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Не удалось создать заказ. Проверьте соединение с API.')),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        );
      },
    );

    tableCtrl.dispose();
    noteCtrl.dispose();

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заказ успешно создан')),
      );
      setState(_load);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<OrderEntity>>(
      future: _future,
      builder: (context, snapshot) {
        final orders = snapshot.data ?? const <OrderEntity>[];
        final backendReady = ApiEndpoints.isEndpointConfigured(ApiEndpoints.ordersUrl);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Заказы', style: AppTypography.pageTitle),
              const SizedBox(height: 12),
              MaisonButton(
                label: '+ Новый заказ',
                onPressed: _openNewOrderDialog,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: MaisonKpiCard(
                      title: 'Текущие заказы',
                      value: backendReady ? '${orders.length}' : '—',
                      subtitle: '',
                      isDark: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: MaisonKpiCard(
                      title: 'Готовы к подаче',
                      value: backendReady
                          ? '${orders.where((o) => o.status == OrderStatus.ready).length}'
                          : '—',
                      subtitle: '',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: (v) {
                  _query = v;
                  setState(_load);
                },
                decoration: const InputDecoration(
                  hintText: 'Номер заказа или стол',
                  prefixIcon: Icon(Icons.search, size: 18),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Все'),
                    selected: _filter == null,
                    onSelected: (_) {
                      _filter = null;
                      setState(_load);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Новые'),
                    selected: _filter == OrderStatus.newOrder,
                    onSelected: (_) {
                      _filter = OrderStatus.newOrder;
                      setState(_load);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Готовятся'),
                    selected: _filter == OrderStatus.cooking,
                    onSelected: (_) {
                      _filter = OrderStatus.cooking;
                      setState(_load);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Готовы'),
                    selected: _filter == OrderStatus.ready,
                    onSelected: (_) {
                      _filter = OrderStatus.ready;
                      setState(_load);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (orders.isEmpty)
                const MaisonEmptyState(message: 'Заказов пока нет.')
              else
                ...orders.map(
                      (o) => OrderCard(
                    order: o,
                    onTap: () => widget.onOpenOrder(o),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
