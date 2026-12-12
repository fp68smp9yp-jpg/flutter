class ApiEndpoints {
  ApiEndpoints._();

  /// Базовый URL от бэкенда (например: 'https://api.maison.kg/v1')
  /// Если у разных разделов будут отдельные полные ссылки ('https://...'),
  /// можно задавать их прямо в константах ниже.
  static const String baseUrl = '';

  static bool get isBackendConfigured =>
      baseUrl.trim().startsWith('http://') ||
      baseUrl.trim().startsWith('https://') ||
      [authLoginUrl, authMeUrl, shiftUrl, bookingsUrl, tablesUrl, ordersUrl]
          .any(_isAbsoluteUrl);

  static bool _isAbsoluteUrl(String value) =>
      value.trim().startsWith('http://') || value.trim().startsWith('https://');

  static bool isEndpointConfigured(String endpoint) =>
      _isAbsoluteUrl(endpoint) || _isAbsoluteUrl(baseUrl);

  // Auth (можно указать путь '/auth/login' или полный URL 'https://.../login')
  static const String authLoginUrl = '/auth/login';
  static const String authMeUrl = '/auth/me';

  // Shift
  static const String shiftUrl = '/shifts/current';

  // Bookings
  static const String bookingsUrl = '/bookings';
  static String bookingByIdUrl(String id) => '$bookingsUrl/$id';
  static String bookingCheckInUrl(String id) => '$bookingsUrl/$id/check-in';
  static String bookingCancelUrl(String id) => '$bookingsUrl/$id/cancel';

  // Floor Plan
  static const String tablesUrl = '/hall/tables';
  static String assignTableUrl(String tableId) => '$tablesUrl/$tableId/assign';

  // Orders
  static const String ordersUrl = '/orders';
  static String orderByIdUrl(String id) => '$ordersUrl/$id';
  static String orderItemsUrl(String id) => '$ordersUrl/$id/items';
  static String orderCommentsUrl(String id) => '$ordersUrl/$id/comments';
  static String orderReceiptUrl(String id) => '$ordersUrl/$id/receipt';
  static String orderPayUrl(String id) => '$ordersUrl/$id/pay';
  static String orderTransferUrl(String id) => '$ordersUrl/$id/transfer';
  static String orderCancelUrl(String id) => '$ordersUrl/$id/cancel';
}
