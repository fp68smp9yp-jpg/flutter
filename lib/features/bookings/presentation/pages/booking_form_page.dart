import 'package:flutter/material.dart';
import '../../../../core/config/api_endpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/maison_app_bar.dart';
import '../../../../core/widgets/maison_button.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';

class BookingFormPage extends StatefulWidget {
  final BookingsRepository repository;
  final Booking? existingBooking;

  const BookingFormPage({
    super.key,
    required this.repository,
    this.existingBooking,
  });

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _date;
  late final TextEditingController _time;
  late final TextEditingController _guests;
  late final TextEditingController _duration;
  late final TextEditingController _table;
  late final TextEditingController _source;
  late final TextEditingController _status;
  late final TextEditingController _wishes;

  bool get isEdit => widget.existingBooking != null;

  @override
  void initState() {
    super.initState();
    final b = widget.existingBooking;
    _name = TextEditingController(text: b?.guestName ?? '');
    _phone = TextEditingController(text: b?.guestPhone ?? '');
    _date = TextEditingController(text: b?.date ?? '');
    _time = TextEditingController(text: b?.startTime ?? '');
    _guests = TextEditingController(text: b != null ? '${b.guestsCount}' : '');
    _duration = TextEditingController();
    _table = TextEditingController(text: b?.tableLabel ?? '');
    _source = TextEditingController(text: b?.source ?? '');
    _status = TextEditingController();
    _wishes = TextEditingController(text: b?.wishes ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _date.dispose();
    _time.dispose();
    _guests.dispose();
    _duration.dispose();
    _table.dispose();
    _source.dispose();
    _status.dispose();
    _wishes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (!ApiEndpoints.isEndpointConfigured(ApiEndpoints.bookingsUrl)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('API бронирований пока не подключён. Данные не отправлены.')),
      );
      return;
    }
    final payload = {
      'guest_name': _name.text.trim(),
      'guest_phone': _phone.text.trim(),
      'date': _date.text.trim(),
      'start_time': _time.text.trim(),
      'guests_count': int.parse(_guests.text.trim()),
      'duration_hours': int.tryParse(_duration.text.trim()),
      'table_label': _table.text.trim(),
      'source': _source.text.trim(),
      'wishes': _wishes.text.trim(),
    };
    try {
      if (isEdit) {
        await widget.repository.updateBooking(widget.existingBooking!.id, payload);
      } else {
        await widget.repository.createBooking(payload);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Не удалось сохранить бронирование. Проверьте соединение с API.')),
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
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEdit ? 'Редактирование брони' : 'Создание бронирования',
                style: AppTypography.pageTitle,
              ),
              const SizedBox(height: 4),
              const Text('Бронирования / Новый визит', style: AppTypography.muted),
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
                    const Text('Гость', style: AppTypography.sectionTitle),
                    const SizedBox(height: 4),
                    const Text('Обязательные поля отмечены звёздочкой', style: TextStyle(fontSize: 11, color: AppColors.mutedText)),
                    const SizedBox(height: 14),
                    _input('Имя гостя *', _name, required: true),
                    _input('Телефон *', _phone, required: true),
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
                    const Text('Детали визита', style: AppTypography.sectionTitle),
                    const SizedBox(height: 14),
                    _input('Дата *', _date, required: true),
                    _input('Время *', _time, required: true),
                    _input('Количество гостей *', _guests, required: true),
                    _input('Продолжительность (часы)', _duration),
                    _input('Стол и зона *', _table, required: true),
                    _input('Источник бронирования', _source),
                    _input('Статус', _status),
                    _input('Пожелания гостя', _wishes, maxLines: 3),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                    const Text('Предпросмотр бронирования', style: AppTypography.sectionTitle),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.badgeWarningBg,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('Черновик', style: TextStyle(fontSize: 11, color: AppColors.badgeWarningText)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _summaryRow('Гость', _name.text),
                    _summaryRow('Время', _time.text),
                    _summaryRow('Стол', _table.text),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.info_outline, size: 16, color: AppColors.accentGold),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Проверка свободного стола появится после подключения API.',
                              style: TextStyle(fontSize: 11, color: AppColors.darkText),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    MaisonButton(
                      label: isEdit ? 'Сохранить изменения' : 'Создать бронирование',
                      onPressed: _save,
                    ),
                    const SizedBox(height: 10),
                    MaisonButton(
                      label: 'Отмена',
                      onPressed: () => Navigator.pop(context),
                      variant: MaisonButtonVariant.dark,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'После создания подтвердите время визита по телефону.',
                      style: TextStyle(fontSize: 11, color: AppColors.mutedText),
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
                  children: const [
                    Text('Ответственный', style: AppTypography.sectionTitle),
                    SizedBox(height: 8),
                    Text('Не назначен', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Данные будут получены из API авторизации.', style: TextStyle(fontSize: 12, color: AppColors.mutedText)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController ctrl, {bool required = false, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        validator: required
            ? (v) {
                if (v == null || v.trim().isEmpty) return 'Обязательное поле';
                if (identical(ctrl, _guests) && int.tryParse(v.trim()) == null) {
                  return 'Введите количество числом';
                }
                return null;
              }
            : null,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: AppColors.surfaceCard,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.muted),
          Text(value.isEmpty ? '—' : value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
