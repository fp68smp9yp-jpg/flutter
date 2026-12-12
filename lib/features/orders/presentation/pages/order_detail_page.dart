import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_app_bar.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../widgets/order_dish_tile.dart';

class OrderDetailPage extends StatefulWidget {
  final OrderEntity order;
  final OrdersRepository repository;

  const OrderDetailPage({
    super.key,
    required this.order,
    required this.repository,
  });

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  Future<void> _addDishes() async {
    final dishCtrl = TextEditingController();
    final saved = await showModalBottomSheet<bool>(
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
              const Text('Добавить блюда в заказ', style: AppTypography.sectionTitle),
              const SizedBox(height: 12),
              TextField(
                controller: dishCtrl,
                decoration: const InputDecoration(
                  labelText: 'Название блюда и количество',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              MaisonButton(
                label: 'Добавить',
                onPressed: () async {
                  if (dishCtrl.text.trim().isEmpty) return;
                  try {
                    final added = await widget.repository.addDish(widget.order.id, {
                      'name': dishCtrl.text.trim(),
                      'quantity': 1,
                    });
                    if (sheetContext.mounted) Navigator.pop(sheetContext, added);
                  } catch (_) {
                    if (sheetContext.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Не удалось добавить блюдо. Проверьте соединение с API.')),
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
    dishCtrl.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Блюдо добавлено.')));
    } else if (saved == false && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('URL API блюд заказа ещё не подключён.')));
    }
  }

  Future<void> _transferOrder() async {
    final tableCtrl = TextEditingController();
    final saved = await showModalBottomSheet<bool>(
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
              const Text('Перенести на другой стол', style: AppTypography.sectionTitle),
              const SizedBox(height: 12),
              TextField(
                controller: tableCtrl,
                decoration: const InputDecoration(
                  labelText: 'Номер стола (например: T06)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              MaisonButton(
                label: 'Перенести',
                onPressed: () async {
                  final tId = tableCtrl.text.trim();
                  if (tId.isEmpty) return;
                  await widget.repository.transferOrder(widget.order.id, tId);
                  if (sheetContext.mounted) {
                    Navigator.pop(sheetContext, true);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
    tableCtrl.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заказ успешно перенесен на новый стол')),
      );
    }
  }

  Future<void> _cancelOrder() async {
    final reasonCtrl = TextEditingController();
    final saved = await showModalBottomSheet<bool>(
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
              const Text('Отменить заказ с причиной', style: AppTypography.sectionTitle),
              const SizedBox(height: 12),
              TextField(
                controller: reasonCtrl,
                decoration: const InputDecoration(
                  labelText: 'Причина отмены',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              MaisonButton(
                label: 'Подтвердить отмену',
                onPressed: () async {
                  final reason = reasonCtrl.text.trim();
                  if (reason.isEmpty) return;
                  await widget.repository.cancelOrder(widget.order.id, reason);
                  if (sheetContext.mounted) {
                    Navigator.pop(sheetContext, true);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
    reasonCtrl.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заказ отменен')),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _addComment() async {
    final commentCtrl = TextEditingController();
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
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
            const Text('Комментарий к заказу', style: AppTypography.sectionTitle),
            const SizedBox(height: 12),
            TextField(
              controller: commentCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Комментарий', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            MaisonButton(
              label: 'Сохранить комментарий',
              onPressed: () async {
                final value = commentCtrl.text.trim();
                if (value.isEmpty) return;
                try {
                  final added = await widget.repository.addComment(widget.order.id, value);
                  if (sheetContext.mounted) Navigator.pop(sheetContext, added);
                } catch (_) {
                  if (sheetContext.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Не удалось сохранить комментарий. Проверьте соединение с API.')),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
    commentCtrl.dispose();
    if (!mounted || submitted == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(submitted ? 'Комментарий сохранён.' : 'URL API комментариев ещё не подключён.')),
    );
  }

  Future<void> _printReceipt() async {
    try {
      final printed = await widget.repository.printReceipt(widget.order.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(printed ? 'Запрос печати отправлен.' : 'URL API печати ещё не подключён.')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Не удалось отправить запрос печати.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MaisonAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Заказ ${widget.order.number}', style: AppTypography.pageTitle),
            const SizedBox(height: 12),
            MaisonButton(label: 'Добавить блюда', onPressed: _addDishes),
            const SizedBox(height: 16),
            const Text('Блюда в заказе', style: AppTypography.sectionTitle),
            const SizedBox(height: 10),
            ...widget.order.dishes.map(
                  (d) => OrderDishTile(dish: d, currency: widget.order.currency),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Итого по заказу', style: AppTypography.sectionTitle),
                  const SizedBox(height: 10),
                  Text(
                    '${widget.order.totalAmount} ${widget.order.currency}',
                    style: AppTypography.kpiValue,
                  ),
                  const SizedBox(height: 14),
                  MaisonButton(
                    label: 'Принять оплату',
                    onPressed: () async {
                      try {
                        await widget.repository.acceptPayment(widget.order.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Запрос оплаты отправлен.')),
                          );
                        }
                      } catch (_) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Не удалось принять оплату. Проверьте соединение с API.')),
                          );
                        }
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  MaisonButton(
                    label: 'Печать пречека',
                    variant: MaisonButtonVariant.dark,
                    onPressed: _printReceipt,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Обслуживание', style: AppTypography.sectionTitle),
                  const SizedBox(height: 12),
                  MaisonButton(
                    label: 'Перенести на стол',
                    variant: MaisonButtonVariant.dark,
                    onPressed: _transferOrder,
                  ),
                  const SizedBox(height: 10),
                  MaisonButton(
                    label: 'Добавить комментарий',
                    variant: MaisonButtonVariant.dark,
                    onPressed: _addComment,
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: _cancelOrder,
                    child: const Text(
                      'Отменить заказ с причиной',
                      style: TextStyle(color: AppColors.badgeDangerText),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
