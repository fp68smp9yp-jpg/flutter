class ApiConstants {
  static const String baseUrl = 'https://restoran-dtbf.onrender.com';

  // Authentication
  static const String login = '/api/auth/login/';
  static const String forgotPassword = '/api/auth/forgot-password/';
  static const String resetPassword = '/api/auth/reset-password/';
  static const String refreshToken = '/api/auth/refresh/';
  static const String me = '/api/auth/me/';

  // Analytics
  static const String shiftOverview = '/api/analytics/shift-overview/';
  static const String analyticsReport = '/api/analytics/report/';
}