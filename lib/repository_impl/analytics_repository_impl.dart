import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../models/analytics_models.dart';
import '../models/overview_models.dart';
import '../repositories/analytics_repository.dart';

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final ApiClient _apiClient;

  AnalyticsRepositoryImpl({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  @override
  Future<ShiftOverviewData> getShiftOverview({
    required OverviewPeriod period,
  }) async {
    final response = await _apiClient.get(
      ApiConstants.shiftOverview,
      queryParameters: {'period': period.apiValue},
    );
    if (response is Map<String, dynamic>) {
      return ShiftOverviewData.fromJson(response);
    }
    throw ApiException(500, 'Некорректный формат данных обзора');
  }

  @override
  Future<AnalyticsReportData> getAnalyticsReport({
    required AnalyticsPeriodType periodType,
    CustomDateRangeParam? customRange,
  }) async {
    final params = <String, String>{
      'period': periodType.apiValue,
    };
    if (periodType == AnalyticsPeriodType.custom && customRange != null) {
      params['date_from'] = customRange.startIso;
      params['date_to'] = customRange.endIso;
    }

    final response = await _apiClient.get(
      ApiConstants.analyticsReport,
      queryParameters: params,
    );
    if (response is Map<String, dynamic>) {
      return AnalyticsReportData.fromJson(response);
    }
    throw ApiException(500, 'Некорректный формат отчёта аналитики');
  }

  @override
  Future<String> exportReport({
    required AnalyticsPeriodType periodType,
    CustomDateRangeParam? customRange,
  }) async {
    final params = <String, String>{
      'period': periodType.apiValue,
      'export': 'true',
    };
    if (periodType == AnalyticsPeriodType.custom && customRange != null) {
      params['date_from'] = customRange.startIso;
      params['date_to'] = customRange.endIso;
    }

    final response = await _apiClient.get(
      ApiConstants.analyticsReport,
      queryParameters: params,
    );
    if (response is Map<String, dynamic> && response['download_url'] != null) {
      return response['download_url'].toString();
    }
    return 'Отчёт сформирован для периода: ${periodType.label}';
  }
}