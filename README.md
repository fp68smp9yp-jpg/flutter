<<<<<<< HEAD
# MAISON CRM

Flutter-панель администратора ресторана: смена, бронирования, план зала и заказы. Экранные виджеты отделены от моделей и сетевого слоя. До подключения API списки и сводки остаются пустыми; демонстрационные записи в интерфейсе не используются.

## Запуск в Chrome

Откройте `lib/main.dart` в Android Studio, выберите устройство `Chrome (web)` и нажмите Run. Для запросов из Chrome сервер API должен разрешать CORS для локального адреса приложения.

## Подключение API

Все URL и пути лежат в `lib/core/config/api_endpoints.dart`. Когда бэкенд выдаст адрес, задайте `baseUrl`, например:

```dart
static const String baseUrl = 'https://api.example.com/v1';
```

Пути разделов уже вынесены в отдельные константы. Если у API разные хосты, вместо пути можно вставить полный URL прямо в соответствующую константу, например `bookingsUrl`. Сетевой слой пропускает запросы, пока для данного endpoint не задан полный URL или `baseUrl`; демо-ответы не подставляются.

| Раздел | Endpoint по умолчанию | Где адаптировать JSON |
|---|---|---|
| Авторизация | `/auth/login`, `/auth/me` | `features/auth/data` |
| Смена | `/shifts/current` | `features/shift/data` |
| Бронирования | `/bookings` и `/bookings/{id}` | `features/bookings/data` |
| План зала | `/hall/tables` | `features/floor_plan/data` |
| Заказы | `/orders` и `/orders/{id}` | `features/orders/data` |

Пути действий заказа и брони (оплата, перенос, отмена, блюда, комментарии, печать, отметка прихода) также находятся в `api_endpoints.dart`. Если контракт команды отличается, поменяйте константу/метод URL или JSON-маппинг в datasource/model; UI и виджеты при этом остаются отдельными.

## Структура

- `lib/core` — тема, общие виджеты, API URL, Dio-клиент и обработка ошибок.
- `lib/features/<раздел>/domain` — сущности и интерфейсы репозиториев.
- `lib/features/<раздел>/data` — модели, remote datasources и реализации репозиториев.
- `lib/features/<раздел>/presentation` — экраны и переиспользуемые виджеты.
- `lib/main.dart` — сборка приложения и передача репозиториев экранам.

Сейчас таблицы, бронирования, смена и заказы получают пустые ответы, пока backend URL не настроен. Формы не показывают фиктивный результат, если соответствующий API не подключён.
=======
# maison11

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
>>>>>>> origin/main
