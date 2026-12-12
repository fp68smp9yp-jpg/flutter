import 'package:flutter/material.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../domain/entities/dining_table.dart';
import '../../domain/repositories/floor_plan_repository.dart';
import '../widgets/table_grid_widget.dart';
import '../widgets/table_inspector_card.dart';

class FloorPlanPage extends StatefulWidget {
  final FloorPlanRepository repository;

  const FloorPlanPage({super.key, required this.repository});

  @override
  State<FloorPlanPage> createState() => _FloorPlanPageState();
}

class _FloorPlanPageState extends State<FloorPlanPage> {
  DiningTable? _selected;
  late Future<List<DiningTable>> _future;

  @override
  void initState() {
    super.initState();
    _loadTables();
  }

  void _loadTables() {
    _future = widget.repository.getTables();
  }

  Future<void> _openAssignDialog(List<DiningTable> tables) async {
    DiningTable? chosenTable = _selected ?? (tables.isNotEmpty ? tables.first : null);
    final bookingIdCtrl = TextEditingController();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Назначить гостей', style: AppTypography.sectionTitle),
                  const SizedBox(height: 12),
                  if (tables.isNotEmpty)
                    DropdownButtonFormField<DiningTable>(
                      value: chosenTable,
                      decoration: const InputDecoration(
                        labelText: 'Стол',
                        border: OutlineInputBorder(),
                      ),
                      items: tables
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text('${t.number} · ${t.seats} места'),
                            ),
                          )
                          .toList(),
                      onChanged: (val) => setModalState(() => chosenTable = val),
                    ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: bookingIdCtrl,
                    decoration: const InputDecoration(
                      labelText: 'ID бронирования',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  MaisonButton(
                    label: 'Назначить',
                    onPressed: () async {
                      final table = chosenTable;
                      final bookingId = bookingIdCtrl.text.trim();
                      if (table == null || bookingId.isEmpty) return;

                      await widget.repository.assignBooking(
                        tableId: table.id,
                        bookingId: bookingId,
                      );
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
      },
    );

    bookingIdCtrl.dispose();

    if (saved == true && mounted) {
      setState(_loadTables);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<DiningTable>>(
      future: _future,
      builder: (context, snapshot) {
        final tables = snapshot.data ?? const <DiningTable>[];
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('План зала', style: AppTypography.pageTitle),
              const SizedBox(height: 12),
              MaisonButton(
                label: '+ Назначить гостей',
                onPressed: tables.isEmpty ? null : () => _openAssignDialog(tables),
              ),
              const SizedBox(height: 14),
              TableGridWidget(
                tables: tables,
                selectedTable: _selected,
                onSelect: (t) => setState(() => _selected = t),
              ),
              if (_selected != null) ...[
                const SizedBox(height: 16),
                TableInspectorCard(table: _selected!),
              ],
            ],
          ),
        );
      },
    );
  }
}
